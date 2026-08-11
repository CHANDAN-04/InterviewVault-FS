import { Component, EventEmitter, OnInit, Output, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { AdminService } from '../../../core/services/admin.service';
import { ToastService } from '../../../core/services/toast.service';
import { QuestionDetail } from '../../../core/models/question.model';
import { DifficultyBadgeComponent } from '../../../shared/components/difficulty-badge/difficulty-badge.component';

@Component({
  selector: 'app-pending-tab',
  standalone: true,
  imports: [CommonModule, FormsModule, DifficultyBadgeComponent],
  styleUrl: '../admin-shared.scss',
  template: `
    @if (loading()) {
      <div class="flex-center" style="padding: 60px 0"><span class="spinner"></span></div>
    } @else if (pending().length === 0) {
      <div class="card empty-row">Nothing waiting for review. New student submissions will show up here.</div>
    } @else {
      @for (q of pending(); track q.questionId) {
        <div class="card review-card">
          <div class="review-header">
            <div>
              <div class="review-title">{{ q.title }}</div>
              <div class="review-meta">
                <app-difficulty-badge [difficulty]="q.difficulty"></app-difficulty-badge>
                <span class="review-pill">{{ q.topicName }}</span>
                @for (c of q.companies; track c) {
                  <span class="review-pill">{{ c }}</span>
                }
              </div>
            </div>
            <span class="text-muted" style="font-size: 12.5px; white-space: nowrap;">
              by {{ q.submittedByName || 'Unknown' }}
            </span>
          </div>

          <p class="review-body">{{ q.description }}</p>

          @if (expandedSolution() === q.questionId) {
            <div class="qd-code-preview">
              <strong style="font-size: 12px; color: var(--text-secondary);">Solution:</strong>
              <p class="review-body" style="margin-top: 6px;">{{ q.solutionText }}</p>
            </div>
          }

          <div class="review-actions">
            <button class="btn btn-outline btn-sm" (click)="toggleSolution(q.questionId)">
              {{ expandedSolution() === q.questionId ? 'Hide solution' : 'View solution' }}
            </button>
            <button class="btn btn-success btn-sm" [disabled]="busyId() === q.questionId" (click)="approve(q)">
              @if (busyId() === q.questionId) { <span class="spinner"></span> } @else { ✓ Approve }
            </button>
            <button class="btn btn-outline btn-sm" style="color: var(--hard); border-color: var(--hard);"
                    [disabled]="busyId() === q.questionId"
                    (click)="toggleReject(q.questionId)">
              ✕ Reject
            </button>
          </div>

          @if (rejectingId() === q.questionId) {
            <div class="reject-inline">
              <input class="input" placeholder="Reason (optional)" [(ngModel)]="rejectReason" />
              <button class="btn btn-outline btn-sm" [disabled]="busyId() === q.questionId" (click)="reject(q)">Confirm reject</button>
            </div>
          }
        </div>
      }
    }
  `,
})
export class PendingTabComponent implements OnInit {
  private adminService = inject(AdminService);
  private toast = inject(ToastService);

  @Output() pendingCountChange = new EventEmitter<number>();

  loading = signal(true);
  pending = signal<QuestionDetail[]>([]);
  busyId = signal<number | null>(null);
  expandedSolution = signal<number | null>(null);
  rejectingId = signal<number | null>(null);
  rejectReason = '';

  ngOnInit(): void {
    this.load();
  }

  load(): void {
    this.loading.set(true);
    this.adminService.getPendingQuestions().subscribe({
      next: (list) => {
        this.pending.set(list);
        this.pendingCountChange.emit(list.length);
        this.loading.set(false);
      },
      error: (err) => {
        this.loading.set(false);
        this.pendingCountChange.emit(0);
        this.toast.show(err?.error?.message || 'Could not load pending questions.', 'error');
      },
    });
  }

  toggleSolution(id: number): void {
    this.expandedSolution.set(this.expandedSolution() === id ? null : id);
  }

  toggleReject(id: number): void {
    this.rejectingId.set(this.rejectingId() === id ? null : id);
    this.rejectReason = '';
  }

  approve(q: QuestionDetail): void {
    this.busyId.set(q.questionId);
    this.adminService.approveQuestion(q.questionId).subscribe({
      next: () => {
        this.toast.show(`"${q.title}" approved and is now live.`, 'success');
        this.pending.update((list) => list.filter((x) => x.questionId !== q.questionId));
        this.pendingCountChange.emit(this.pending().length);
        this.busyId.set(null);
      },
      error: (err) => {
        this.busyId.set(null);
        this.toast.show(err?.error?.message || 'Could not approve — check for a duplicate.', 'error');
      },
    });
  }

  reject(q: QuestionDetail): void {
    this.busyId.set(q.questionId);
    this.adminService.rejectQuestion(q.questionId, this.rejectReason || undefined).subscribe({
      next: () => {
        this.toast.show(`"${q.title}" was rejected.`, 'info');
        this.pending.update((list) => list.filter((x) => x.questionId !== q.questionId));
        this.pendingCountChange.emit(this.pending().length);
        this.busyId.set(null);
        this.rejectingId.set(null);
      },
      error: () => {
        this.busyId.set(null);
        this.toast.show('Could not reject this question.', 'error');
      },
    });
  }
}
