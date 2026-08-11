/**
 * Output Panel Component
 * Displays program output and error messages
 */

import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { CompilerService } from '../../services/compiler.service';

@Component({
  selector: 'app-output-panel',
  standalone: true,
  imports: [CommonModule],
  template: `
    <div class="output-section">
      <div class="panel-header">
        <h4 class="panel-title">
          {{ compilerService.hasError() ? 'Error (stderr)' : 'Output (stdout)' }}
        </h4>
        @if (compilerService.hasError()) {
          <span class="panel-hint error">⚠ Error</span>
        } @else if (compilerService.hasOutput()) {
          <span class="panel-hint success">✓ Success</span>
        } @else {
          <span class="panel-hint">No output yet</span>
        }
      </div>

      <div class="output-container">
        @if (compilerService.hasError()) {
          <pre class="output-text error">{{ compilerService.stderr() || '(no stderr)' }}</pre>
        } @else {
          <pre class="output-text">{{ compilerService.stdout() || '(no output)' }}</pre>
        }
      </div>
    </div>
  `,
  styles: [
    `
      .output-section {
        display: flex;
        flex-direction: column;
        height: 100%;
        background: var(--bg-primary);
        border-radius: var(--radius-md);
        border: 1px solid var(--border-color);
        overflow: hidden;
      }

      .panel-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 12px 16px;
        border-bottom: 1px solid var(--border-color);
        background: var(--bg-secondary);
      }

      .panel-title {
        margin: 0;
        font-size: 13px;
        font-weight: 600;
        color: var(--text-primary);
      }

      .panel-hint {
        font-size: 11px;
        color: var(--text-muted);
        font-weight: 500;

        &.success {
          color: var(--success);
        }

        &.error {
          color: var(--danger);
        }
      }

      .output-container {
        flex: 1;
        overflow-y: auto;
        padding: 12px 16px;
        font-family: var(--font-mono);
        font-size: 12px;
        line-height: 1.5;
        background: var(--bg-primary);

        /* Scrollbar styling */
        &::-webkit-scrollbar {
          width: 8px;
        }

        &::-webkit-scrollbar-track {
          background: var(--bg-secondary);
        }

        &::-webkit-scrollbar-thumb {
          background: var(--bg-elevated);
          border-radius: 4px;

          &:hover {
            background: var(--bg-tertiary);
          }
        }
      }

      .output-text {
        margin: 0;
        white-space: pre-wrap;
        word-break: break-word;
        color: var(--text-primary);

        &.error {
          color: var(--danger);
        }
      }
    `,
  ],
})
export class OutputPanelComponent {
  protected compilerService = inject(CompilerService);
}
