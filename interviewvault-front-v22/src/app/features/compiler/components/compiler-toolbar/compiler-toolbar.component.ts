/**
 * Compiler Toolbar Component
 * Contains action buttons: Run, Reset, Copy, Fullscreen
 */

import { Component, inject, Input, Output, EventEmitter } from '@angular/core';
import { CommonModule } from '@angular/common';
import { CompilerService } from '../../services/compiler.service';
import { ToastService } from '../../../../core/services/toast.service';
import { LanguageSelectorComponent } from '../language-selector/language-selector.component';

@Component({
  selector: 'app-compiler-toolbar',
  standalone: true,
  imports: [CommonModule, LanguageSelectorComponent],
  template: `
    <div class="toolbar">
      <app-language-selector></app-language-selector>

      <div class="toolbar-spacer"></div>

      <div class="button-group">
        <button
          class="btn btn-toolbar"
          [disabled]="compilerService.isRunning()"
          (click)="onRun()"
          title="Run code (Ctrl+Enter)"
        >
          <span class="btn-icon">▶</span>
          <span>Run</span>
        </button>

        <button
          class="btn btn-toolbar"
          [disabled]="compilerService.isRunning()"
          (click)="onReset()"
          title="Reset to default code"
        >
          <span class="btn-icon">↻</span>
          <span>Reset</span>
        </button>

        <button
          class="btn btn-toolbar"
          [disabled]="compilerService.isRunning()"
          (click)="onCopy()"
          title="Copy code to clipboard"
        >
          <span class="btn-icon">📋</span>
          <span>Copy</span>
        </button>

        <button
          class="btn btn-toolbar btn-submit"
          [disabled]="compilerService.isRunning()"
          (click)="submitClicked.emit()"
          title="Submit solution"
        >
          <span class="btn-icon">🚀</span>
          <span>Submit</span>
        </button>

        <button
          class="btn btn-toolbar"
          [disabled]="compilerService.isRunning()"
          (click)="onFullscreen()"
          title="Toggle fullscreen mode"
        >
          <span class="btn-icon">⛶</span>
          <span>Fullscreen</span>
        </button>
      </div>
    </div>
  `,
  styles: [
    `
      .toolbar {
        display: flex;
        align-items: center;
        gap: 16px;
        padding: 12px 16px;
        border-bottom: 1px solid var(--border-color);
        background: var(--bg-secondary);
      }

      .toolbar-spacer {
        flex: 1;
      }

      .button-group {
        display: flex;
        gap: 8px;
        align-items: center;
      }

      .btn-toolbar {
        display: flex;
        align-items: center;
        gap: 6px;
        padding: 8px 12px;
        border-radius: var(--radius-md);
        background: var(--bg-tertiary);
        border: 1px solid var(--border-color);
        color: var(--text-primary);
        font-size: 12px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.15s ease;
        white-space: nowrap;

        &:hover:not(:disabled) {
          background: var(--bg-elevated);
          border-color: var(--accent);
          color: var(--accent);
        }

        &:active:not(:disabled) {
          transform: scale(0.98);
        }

        &:disabled {
          opacity: 0.5;
          cursor: not-allowed;
        }

        .btn-icon {
          font-size: 14px;
        }
      }

      .btn-submit {
        background: var(--accent);
        border-color: var(--accent);
        color: #fff;

        &:hover:not(:disabled) {
          background: var(--accent-hover);
          border-color: var(--accent-hover);
          color: #fff;
        }
      }

      @media (max-width: 768px) {
        .toolbar {
          flex-wrap: wrap;
          gap: 8px;
        }

        .button-group {
          order: 3;
          width: 100%;
          justify-content: flex-end;
        }

        .btn-toolbar span:not(.btn-icon) {
          display: none;
        }
      }
    `,
  ],
})
export class CompilerToolbarComponent {
  @Input() questionId!: number;
  @Output() submitClicked = new EventEmitter<void>();

  protected compilerService = inject(CompilerService);
  private toast = inject(ToastService);

  onRun(): void {
    this.compilerService.executeCode(this.questionId);
  }

  onReset(): void {
    this.compilerService.resetCode();
    this.toast.show('Code reset to default', 'info');
  }

  onCopy(): void {
    const code = this.compilerService.code();
    navigator.clipboard.writeText(code).then(() => {
      this.toast.show('Code copied to clipboard!', 'success');
    });
  }

  onFullscreen(): void {
    this.compilerService.toggleFullscreen();
  }
}
