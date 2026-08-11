import { Component, inject } from '@angular/core';
import { ToastService } from '../../../core/services/toast.service';

@Component({
  selector: 'app-locked-compiler',
  standalone: true,
  template: `
    <div class="locked-panel" (click)="notify()">
      <div class="blurred-code">
        <div class="fake-line" style="width: 40%"></div>
        <div class="fake-line" style="width: 70%"></div>
        <div class="fake-line" style="width: 55%"></div>
        <div class="fake-line" style="width: 80%"></div>
        <div class="fake-line" style="width: 35%"></div>
        <div class="fake-line" style="width: 60%"></div>
      </div>
      <div class="lock-overlay">
        <div class="lock-circle">🔒</div>
        <div class="lock-title">Online Compiler</div>
        <div class="lock-subtitle">Coming soon — feature under progress</div>
      </div>
    </div>
  `,
  styles: [`
    .locked-panel {
      position: relative;
      height: 260px;
      border-radius: var(--radius-lg);
      border: 1px solid var(--border-color);
      background: var(--bg-primary);
      overflow: hidden;
      cursor: pointer;
    }
    .blurred-code {
      padding: 24px;
      filter: blur(5px);
      opacity: 0.5;
    }
    .fake-line {
      height: 12px;
      border-radius: 4px;
      background: var(--bg-tertiary);
      margin-bottom: 14px;
    }
    .lock-overlay {
      position: absolute;
      inset: 0;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      gap: 6px;
      background: rgba(13, 17, 23, 0.35);
    }
    .lock-circle {
      width: 56px;
      height: 56px;
      border-radius: 50%;
      background: var(--bg-elevated);
      border: 1px solid var(--border-color-strong);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 22px;
      margin-bottom: 4px;
      transition: transform 0.15s ease;
    }
    .locked-panel:hover .lock-circle {
      transform: scale(1.08);
    }
    .lock-title {
      font-weight: 700;
      font-size: 14.5px;
      color: var(--text-primary);
    }
    .lock-subtitle {
      font-size: 12.5px;
      color: var(--text-muted);
    }
  `],
})
export class LockedCompilerComponent {
  private toast = inject(ToastService);

  notify(): void {
    this.toast.show('⚡ Online compiler is under progress — coming soon!', 'info');
  }
}
