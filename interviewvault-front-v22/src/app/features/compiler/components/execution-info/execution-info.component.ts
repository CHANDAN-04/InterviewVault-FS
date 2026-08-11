/**
 * Execution Info Component
 * Displays execution time, memory usage, and status
 */

import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { CompilerService } from '../../services/compiler.service';

@Component({
  selector: 'app-execution-info',
  standalone: true,
  imports: [CommonModule],
  template: `
    <div class="execution-info">
      @if (compilerService.hasOutput() || compilerService.hasError()) {
        <div class="info-item">
          <span class="info-label">Time:</span>
          <span class="info-value"
            >{{ compilerService.executionTime() | number: '1.0-2' }} ms</span
          >
        </div>

        <div class="info-divider"></div>

        <div class="info-item">
          <span class="info-label">Memory:</span>
          <span class="info-value"
            >{{ compilerService.memoryUsed() | number: '1.0-2' }} MB</span
          >
        </div>

        <div class="info-divider"></div>

        <div class="info-item">
          <span class="info-label">Status:</span>
          @if (compilerService.hasError()) {
            <span class="info-value error">❌ Error</span>
          } @else {
            <span class="info-value success">✓ Success</span>
          }
        </div>
      } @else {
        <span class="info-placeholder">Run code to see execution info</span>
      }
    </div>
  `,
  styles: [
    `
      .execution-info {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 12px 16px;
        background: var(--bg-secondary);
        border-radius: var(--radius-md);
        border: 1px solid var(--border-color);
        font-size: 12px;
        min-height: 44px;
      }

      .info-item {
        display: flex;
        align-items: center;
        gap: 8px;
      }

      .info-label {
        color: var(--text-muted);
        font-weight: 600;
      }

      .info-value {
        color: var(--text-primary);
        font-family: var(--font-mono);
        font-weight: 500;

        &.success {
          color: var(--success);
        }

        &.error {
          color: var(--danger);
        }
      }

      .info-divider {
        width: 1px;
        height: 16px;
        background: var(--border-color);
      }

      .info-placeholder {
        color: var(--text-muted);
        font-style: italic;
      }
    `,
  ],
})
export class ExecutionInfoComponent {
  protected compilerService = inject(CompilerService);
}
