import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { CompilerService } from '../../services/compiler.service';
import { Input } from '@angular/core';

@Component({
  selector: 'app-stdin-panel',
  standalone: true,
  imports: [CommonModule, FormsModule],
  template: `
    <div class="stdin-container">
      <textarea
        class="stdin-input"
        [ngModel]="stdin"
        (ngModelChange)="onStdinChange($event)"
        placeholder="Enter custom input..."
      ></textarea>

      <div class="actions">
        <button class="run-btn" [disabled]="compilerService.isRunning()" (click)="runCustom()">
          Run Custom
        </button>
      </div>
    </div>
  `,
  styles: [
    `
      :host {
        display: block;
      }

      .stdin-container {
        display: flex;
        flex-direction: column;
        gap: 12px;
      }

      .stdin-input {
        width: 100%;
        min-height: 120px;

        resize: vertical;

        border: 1px solid var(--border-color);

        border-radius: var(--radius-md);

        background: var(--bg-primary);

        color: var(--text-primary);

        padding: 14px;

        outline: none;

        font-size: 13px;

        font-family: var(--font-mono);

        line-height: 1.6;
      }

      .stdin-input:focus {
        border-color: var(--accent);
      }

      .actions {
        display: flex;
        justify-content: flex-end;
      }

      .run-btn {
        padding: 10px 20px;

        border: none;

        border-radius: var(--radius-md);

        background: var(--accent);

        color: white;

        cursor: pointer;

        font-weight: 600;

        transition: 0.2s;
      }

      .run-btn:hover:not(:disabled) {
        opacity: 0.92;
      }

      .run-btn:disabled {
        opacity: 0.5;
        cursor: not-allowed;
      }
    `,
  ],
})
export class StdinPanelComponent {
  @Input({ required: true })
  questionId!: number;

  protected compilerService = inject(CompilerService);

  get stdin(): string {
    return this.compilerService.stdin();
  }

  onStdinChange(value: unknown): void {
    if (typeof value !== 'string') {
      return;
    }

    this.compilerService.updateStdin(value);
  }

  async runCustom(): Promise<void> {
    try {
      await this.compilerService.executeCode(this.questionId);
    } catch (e) {
      console.error(e);
    }
  }
}
