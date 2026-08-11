import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ToastService } from '../../../core/services/toast.service';

@Component({
  selector: 'app-toast-container',
  standalone: true,
  imports: [CommonModule],
  template: `
    <div class="toast-stack">
      @for (toast of toastService.toasts(); track toast.id) {
        <div class="toast" [class]="'toast-' + toast.type" (click)="toastService.dismiss(toast.id)">
          @if (toast.type === 'success') {
            <span class="toast-icon">✓</span>
          } @else if (toast.type === 'error') {
            <span class="toast-icon">✕</span>
          } @else {
            <span class="toast-icon">🔒</span>
          }
          <span>{{ toast.text }}</span>
        </div>
      }
    </div>
  `,
  styles: [`
    .toast-stack {
      position: fixed;
      top: 20px;
      right: 20px;
      z-index: 2000;
      display: flex;
      flex-direction: column;
      gap: 10px;
      max-width: 340px;
    }
    .toast {
      display: flex;
      align-items: center;
      gap: 10px;
      background: var(--bg-elevated);
      border: 1px solid var(--border-color-strong);
      color: var(--text-primary);
      padding: 14px 16px;
      border-radius: var(--radius-md);
      box-shadow: var(--shadow-lg);
      font-size: 13.5px;
      font-weight: 500;
      cursor: pointer;
      animation: fadeInUp 0.25s ease;
    }
    .toast-icon {
      flex-shrink: 0;
      width: 22px;
      height: 22px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 12px;
      background: var(--accent-soft);
      color: var(--accent);
    }
    .toast-success .toast-icon { background: var(--easy-soft); color: var(--easy); }
    .toast-error .toast-icon { background: var(--hard-soft); color: var(--hard); }
  `],
})
export class ToastContainerComponent {
  toastService = inject(ToastService);
}
