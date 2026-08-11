/**
 * Compiler Service
 * Handles compiler state and communicates with the Spring Boot backend.
 */

import { Injectable, computed, inject, signal } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { firstValueFrom } from 'rxjs';

import { environment } from '../../../../environments/environment';

import {
  CompilerState,
  ProgrammingLanguage,
  RunCodeRequest,
  RunCodeResponse,
} from '../models/compiler.model';
import { SubmissionService } from './submission.service';

import { DEFAULT_LANGUAGE, LANGUAGE_CONFIGS } from '../constants/language.constants';

@Injectable({
  providedIn: 'root',
})
export class CompilerService {
  private readonly http = inject(HttpClient);
  private readonly submissionService = inject(SubmissionService);

  private readonly runUrl = `${environment.apiUrl}/compiler/run`;

  // ------------------------------------------------------------------------
  // Signals
  // ------------------------------------------------------------------------

  private readonly selectedLanguageSignal = signal<ProgrammingLanguage>(DEFAULT_LANGUAGE);

  private readonly codeSignal = signal<string>(LANGUAGE_CONFIGS[DEFAULT_LANGUAGE].placeholder);

  private readonly stdinSignal = signal<string>('');

  private readonly stdoutSignal = signal<string>('');

  private readonly stderrSignal = signal<string>('');

  private readonly isRunningSignal = signal<boolean>(false);

  private readonly isFullscreenSignal = signal<boolean>(false);

  private readonly executionTimeSignal = signal<number>(0);

  private readonly memoryUsedSignal = signal<number>(0);

  private readonly hasErrorSignal = signal<boolean>(false);

  // ------------------------------------------------------------------------
  // Readonly Signals
  // ------------------------------------------------------------------------

  readonly selectedLanguage = this.selectedLanguageSignal.asReadonly();

  readonly code = this.codeSignal.asReadonly();

  readonly stdin = this.stdinSignal.asReadonly();

  readonly stdout = this.stdoutSignal.asReadonly();

  readonly stderr = this.stderrSignal.asReadonly();

  readonly isRunning = this.isRunningSignal.asReadonly();

  readonly isFullscreen = this.isFullscreenSignal.asReadonly();

  readonly executionTime = this.executionTimeSignal.asReadonly();

  readonly memoryUsed = this.memoryUsedSignal.asReadonly();

  readonly hasError = this.hasErrorSignal.asReadonly();

  readonly currentLanguageConfig = computed(() => LANGUAGE_CONFIGS[this.selectedLanguageSignal()]);

  readonly hasOutput = computed(() => {
    return this.stdoutSignal().trim().length > 0 || this.stderrSignal().trim().length > 0;
  });

  // ------------------------------------------------------------------------
  // Language
  // ------------------------------------------------------------------------

  setLanguage(language: ProgrammingLanguage): void {
    if (language === this.selectedLanguageSignal()) {
      return;
    }

    this.selectedLanguageSignal.set(language);

    this.codeSignal.set(LANGUAGE_CONFIGS[language].placeholder);

    this.clearOutput();
  }

  // ------------------------------------------------------------------------
  // Editor
  // ------------------------------------------------------------------------

  updateCode(code: string): void {
    this.codeSignal.set(code);
  }

  updateStdin(stdin: string): void {
    this.stdinSignal.set(stdin);
  }

  resetCode(): void {
    this.codeSignal.set(LANGUAGE_CONFIGS[this.selectedLanguageSignal()].placeholder);

    this.clearOutput();
  }

  // ------------------------------------------------------------------------
  // Fullscreen
  // ------------------------------------------------------------------------

  toggleFullscreen(): void {
    this.isFullscreenSignal.update((value) => !value);
  }

  exitFullscreen(): void {
    this.isFullscreenSignal.set(false);
  }

  // ------------------------------------------------------------------------
  // Execute Code
  // ------------------------------------------------------------------------

  async executeCode(questionId: number): Promise<RunCodeResponse> {
    this.isRunningSignal.set(true);

    this.clearOutput();

    const rawStdin = this.stdinSignal();
    const normalizedStdin = this.normalizeStdin(rawStdin);

    try {
      // No custom input means evaluate against test cases and show pass/fail summary.
      if (normalizedStdin.length === 0) {
        const submission = await firstValueFrom(
          this.submissionService.submit({
            language: this.selectedLanguageSignal(),
            sourceCode: this.codeSignal(),
            questionId,
            stdin: '',
          }),
        );

        const isAccepted = submission.status === 'ACCEPTED';
        const summary =
          submission.message?.trim() ||
          `Passed ${submission.passedCount}/${submission.totalTests} test cases`;

        const stdout = isAccepted ? summary : '';
        const stderr = isAccepted ? '' : summary;

        this.stdoutSignal.set(stdout);
        this.stderrSignal.set(stderr);
        this.executionTimeSignal.set(submission.executionTime ?? 0);
        this.memoryUsedSignal.set(submission.memoryUsed ?? 0);
        this.hasErrorSignal.set(!isAccepted);

        return {
          status: isAccepted ? 'SUCCESS' : 'FAILED',
          stdout,
          stderr,
          exitCode: isAccepted ? 0 : 1,
          signal: undefined,
          executionTime: submission.executionTime ?? 0,
          memoryUsed: submission.memoryUsed ?? 0,
          progressUpdated: false,
          progressStatus: submission.progressStatus ?? '',
        };
      }

      const request: RunCodeRequest = {
        questionId,
        language: this.selectedLanguageSignal(),
        sourceCode: this.codeSignal(),
        stdin: normalizedStdin,
      };

      const response = await firstValueFrom(this.http.post<RunCodeResponse>(this.runUrl, request));

      const stdout = response.stdout ?? '';
      let stderr = response.stderr ?? '';

      // Some upstream compiler failures return a generic stderr while putting
      // actionable details in stdout/output. Prefer that detail for UI display.
      if (
        response.status !== 'SUCCESS' &&
        stderr.trim().toLowerCase() === 'internal error: code execution failed' &&
        stdout.trim().length > 0
      ) {
        stderr = stdout;
      }

      this.stdoutSignal.set(stdout);

      this.stderrSignal.set(stderr);

      this.executionTimeSignal.set(response.executionTime ?? 0);

      this.memoryUsedSignal.set(response.memoryUsed ?? 0);

      this.hasErrorSignal.set(response.status !== 'SUCCESS' || stderr.length > 0);

      return response;
    } catch (error: any) {
      const backendPayload = error?.error;
      let message = 'Unable to connect to compiler server.';

      if (typeof backendPayload === 'string' && backendPayload.trim().length > 0) {
        message = backendPayload;
      } else if (backendPayload?.stderr) {
        message = backendPayload.stderr;
      } else if (backendPayload?.message) {
        message = backendPayload.message;
      } else if (backendPayload) {
        message = JSON.stringify(backendPayload);
      } else if (error?.message) {
        message = error.message;
      }

      if (error?.status) {
        message = `[HTTP ${error.status}] ${message}`;
      }

      this.stderrSignal.set(message);

      this.hasErrorSignal.set(true);

      throw error;
    } finally {
      this.isRunningSignal.set(false);
    }
  }

  private normalizeStdin(stdin: string): string {
    if (!stdin) {
      return '';
    }

    // Normalize line endings first.
    const lf = stdin.replace(/\r\n/g, '\n');

    // Remove only leading/trailing blank lines (often introduced by copy/paste from formatted blocks).
    const trimmedEdges = lf.replace(/^(?:[ \t]*\n)+/, '').replace(/(?:\n[ \t]*)+$/, '');

    if (!trimmedEdges) {
      return '';
    }

    // Keep a final newline for input()-style readers.
    return trimmedEdges.endsWith('\n') ? trimmedEdges : `${trimmedEdges}\n`;
  }

  // ------------------------------------------------------------------------
  // Output
  // ------------------------------------------------------------------------

  clearOutput(): void {
    this.stdoutSignal.set('');

    this.stderrSignal.set('');

    this.executionTimeSignal.set(0);

    this.memoryUsedSignal.set(0);

    this.hasErrorSignal.set(false);
  }

  // ------------------------------------------------------------------------
  // Snapshot
  // ------------------------------------------------------------------------

  getState(): CompilerState {
    return {
      selectedLanguage: this.selectedLanguageSignal(),
      code: this.codeSignal(),
      stdin: this.stdinSignal(),
      stdout: this.stdoutSignal(),
      stderr: this.stderrSignal(),
      isRunning: this.isRunningSignal(),
      isFullscreen: this.isFullscreenSignal(),
      executionTime: this.executionTimeSignal(),
      memoryUsed: this.memoryUsedSignal(),
      hasError: this.hasErrorSignal(),
    };
  }
}
