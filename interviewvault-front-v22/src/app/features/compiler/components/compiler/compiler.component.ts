/**
 * Compiler Component
 * Main component orchestrating all compiler UI
 * Provides responsive layout with fullscreen support
 */

import {
  Component,
  inject,
  HostListener,
  Input,
  Output,
  EventEmitter,
  signal,
  effect,
  OnDestroy,
} from '@angular/core';
import { CommonModule } from '@angular/common';
import { CompilerService } from '../../services/compiler.service';
import { SubmissionService, SubmissionResponse } from '../../services/submission.service';
import { CompilerToolbarComponent } from '../compiler-toolbar/compiler-toolbar.component';
import { CodeEditorComponent } from '../code-editor/code-editor.component';
import { StdinPanelComponent } from '../stdin-panel/stdin-panel.component';
import { OutputPanelComponent } from '../output-panel/output-panel.component';
import { ExecutionInfoComponent } from '../execution-info/execution-info.component';
import { TestCasePanel } from '../test-case-panel/test-case-panel';
import { AdminComponent } from '../../../admin/admin.component';
@Component({
  selector: 'app-compiler',
  standalone: true,
  imports: [
    CommonModule,
    CompilerToolbarComponent,
    CodeEditorComponent,
    StdinPanelComponent,
    OutputPanelComponent,
    ExecutionInfoComponent,

    TestCasePanel,
  ],
  template: `
    <div class="compiler-container" [class.fullscreen]="compilerService.isFullscreen()">
      @if (compilerService.isFullscreen()) {
        <button class="fullscreen-close" (click)="exitFullscreen()" title="Exit Fullscreen">
          ✕
        </button>
      }

      <div class="compiler-panel">
        <app-compiler-toolbar [questionId]="questionId" (submitClicked)="onSubmit()">
        </app-compiler-toolbar>

        <div class="compiler-content">
          @if (submissionResult(); as result) {
            <div
              class="submission-result submission-toast"
              [class.accepted]="result.status === 'ACCEPTED'"
              [class.rejected]="result.status === 'REJECTED'"
            >
              <span>
                {{ result.status === 'ACCEPTED' ? '✅' : '❌' }}
              </span>

              <span>
                {{ result.message }}
              </span>

              @if (result.executionTime) {
                <span class="result-meta"> {{ result.executionTime }} ms </span>
              }
            </div>
          }

          <!-- ========================= -->
          <!-- MONACO EDITOR             -->
          <!-- ========================= -->

          <section class="editor-section">
            <app-code-editor></app-code-editor>
          </section>

          <!-- ========================= -->
          <!-- SAMPLE TEST CASES         -->
          <!-- ========================= -->

          <section class="testcase-section">
            <app-test-case-panel [questionId]="questionId"></app-test-case-panel>
          </section>

          <!-- ========================= -->
          <!-- CUSTOM INPUT              -->
          <!-- ========================= -->

          <section class="custom-input-section">
            <div class="custom-header">Custom Input</div>

            <app-stdin-panel [questionId]="questionId">></app-stdin-panel>
          </section>

          <!-- ========================= -->
          <!-- OUTPUT                    -->
          <!-- ========================= -->

          <section class="bottom-section">
            <div class="output-panel">
              <app-output-panel></app-output-panel>
            </div>

            <div class="execution-panel">
              <app-execution-info></app-execution-info>
            </div>
          </section>

          @if (submitting()) {
            <div class="submitting-overlay">
              <span class="spinner"></span>

              <span> Running all test cases... </span>
            </div>
          }
        </div>
      </div>
    </div>
  `,
  styles: [
    `
      :host {
        display: block;
        height: 100%;
      }

      .compiler-container {
        display: flex;
        flex-direction: column;
        height: 100%;
        min-height: 0;
      }

      .compiler-container.fullscreen {
        position: fixed;
        inset: 0;
        width: 100vw;
        height: 100vh;
        z-index: 9999;
      }

      .fullscreen-close {
        position: absolute;
        right: 18px;
        top: 18px;
        width: 34px;
        height: 34px;
        border-radius: 50%;
        border: 1px solid var(--border-color);
        background: var(--bg-secondary);
        color: var(--text-primary);
        cursor: pointer;
        z-index: 1000;
      }

      .compiler-panel {
        display: flex;
        flex-direction: column;
        flex: 1;
        min-height: 0;
      }

      .compiler-content {
        display: flex;
        flex-direction: column;

        flex: 1;

        overflow-y: auto;

        overflow-x: hidden;

        padding: 16px;

        gap: 16px;
      }

      /* =================================================== */

      .editor-section {
        height: 58vh;
        min-height: 500px;
        display: flex;
        border-radius: var(--radius-lg);
        overflow: hidden;
        border: 1px solid var(--border-color);
      }

      .editor-section app-code-editor {
        flex: 1;
      }

      /* =================================================== */

      .testcase-section {
        display: flex;
        flex-direction: column;
        gap: 14px;

        border: 1px solid var(--border-color);

        border-radius: var(--radius-lg);

        background: var(--bg-secondary);

        padding: 16px;
      }

      .section-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
      }

      .section-header h3 {
        margin: 0;
        font-size: 15px;
        font-weight: 600;
      }

      .case-tabs {
        display: flex;
        gap: 10px;
      }

      .case {
        padding: 8px 18px;
        border-radius: 999px;
        border: 1px solid var(--border-color);
        background: transparent;
        cursor: pointer;
        color: var(--text-secondary);
        transition: 0.2s;
      }

      .case.active {
        background: var(--accent);
        color: white;
        border-color: var(--accent);
      }

      .sample-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 16px;
      }

      .sample-card {
        border: 1px solid var(--border-color);
        border-radius: var(--radius-md);
        overflow: hidden;
        background: var(--bg-primary);
      }

      .sample-title {
        padding: 12px 14px;
        font-weight: 600;
        border-bottom: 1px solid var(--border-color);
        background: var(--bg-tertiary);
      }

      .sample-body {
        padding: 14px;
        font-family: monospace;
        white-space: pre-wrap;
        min-height: 80px;
      }

      /* =================================================== */

      .custom-input-section {
        display: flex;
        flex-direction: column;
        gap: 10px;
      }

      .custom-header {
        font-size: 14px;
        font-weight: 600;
      }

      /* =================================================== */

      .bottom-section {
        display: grid;
        grid-template-columns: 2fr 1fr;
        gap: 16px;
        align-items: stretch;
      }

      .output-panel {
        min-height: 220px;
      }

      .execution-panel {
        display: flex;
        align-items: stretch;
      }

      .execution-panel app-execution-info {
        width: 100%;
      }

      /* =================================================== */

      .submission-result {
        display: flex;
        align-items: center;
        gap: 10px;

        padding: 12px 16px;

        border-radius: var(--radius-md);

        font-size: 13px;

        font-weight: 600;
      }

      .submission-toast {
        position: sticky;
        top: 0;
        z-index: 20;
      }

      .submission-result.accepted {
        background: rgba(0, 180, 100, 0.12);
        color: var(--success);
        border: 1px solid var(--success);
      }

      .submission-result.rejected {
        background: rgba(220, 70, 70, 0.12);
        color: var(--danger);
        border: 1px solid var(--danger);
      }

      .result-meta {
        margin-left: auto;
        opacity: 0.8;
      }

      .submitting-overlay {
        display: flex;
        align-items: center;
        gap: 10px;

        padding: 12px 16px;

        border-radius: var(--radius-md);

        background: var(--bg-secondary);
      }

      /* =================================================== */

      @media (max-width: 1100px) {
        .sample-grid {
          grid-template-columns: 1fr;
        }

        .bottom-section {
          grid-template-columns: 1fr;
        }
      }

      @media (max-width: 768px) {
        .compiler-content {
          padding: 10px;
        }

        .editor-section {
          min-height: 320px;

          height: 45vh;
        }

        .section-header {
          flex-direction: column;

          align-items: flex-start;

          gap: 10px;
        }

        .case-tabs {
          flex-wrap: wrap;
        }
      }
    `,
  ],
})
export class CompilerComponent implements OnDestroy {
  @Input() questionId!: number;
  @Output() submitted = new EventEmitter<SubmissionResponse>();

  protected compilerService = inject(CompilerService);
  private submissionService = inject(SubmissionService);

  submitting = signal(false);
  submissionResult = signal<SubmissionResponse | null>(null);
  private submissionToastTimer: ReturnType<typeof setTimeout> | null = null;

  constructor() {
    effect(() => {
      if (this.compilerService.isRunning()) {
        this.clearSubmissionResult();
      }
    });
  }

  onSubmit(): void {
    if (this.submitting()) return;
    if (this.questionId == null) return;

    // Submit and Run are separate flows; clear previous run output to avoid stale error display.
    this.compilerService.clearOutput();

    this.submitting.set(true);
    this.clearSubmissionResult();

    this.submissionService
      .submit({
        language: this.compilerService.selectedLanguage(),
        sourceCode: this.compilerService.code(),
        questionId: this.questionId,
        stdin: this.compilerService.stdin(),
      })
      .subscribe({
        next: (res) => {
          this.showSubmissionResult(res);
          this.submitted.emit(res);
          this.submitting.set(false);
        },
        error: () => this.submitting.set(false),
      });
  }

  ngOnDestroy(): void {
    this.clearSubmissionToastTimer();
  }

  private showSubmissionResult(result: SubmissionResponse): void {
    this.clearSubmissionToastTimer();
    this.submissionResult.set(result);
    this.submissionToastTimer = setTimeout(() => {
      this.submissionResult.set(null);
      this.submissionToastTimer = null;
    }, 5000);
  }

  private clearSubmissionResult(): void {
    this.clearSubmissionToastTimer();
    this.submissionResult.set(null);
  }

  private clearSubmissionToastTimer(): void {
    if (this.submissionToastTimer) {
      clearTimeout(this.submissionToastTimer);
      this.submissionToastTimer = null;
    }
  }

  exitFullscreen(): void {
    this.compilerService.exitFullscreen();
  }

  @HostListener('window:keydown', ['$event'])
  handleKeyboardEvent(event: KeyboardEvent): void {
    if (event.key === 'Escape' && this.compilerService.isFullscreen()) {
      this.exitFullscreen();
    }
    if ((event.ctrlKey || event.metaKey) && event.key === 'Enter') {
      event.preventDefault();
      this.compilerService.executeCode(this.questionId);
    }
  }
}
