import { Component, DestroyRef, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ActivatedRoute, Router, RouterLink } from '@angular/router';
import { takeUntilDestroyed } from '@angular/core/rxjs-interop';

import { QuestionService } from '../../core/services/question.service';
import { ProgressService } from '../../core/services/progress.service';
import { AuthService } from '../../core/services/auth.service';
import { ToastService } from '../../core/services/toast.service';

import { QuestionDetail } from '../../core/models/question.model';
import { ProgressStatus } from '../../core/models/progress.model';

import { DifficultyBadgeComponent } from '../../shared/components/difficulty-badge/difficulty-badge.component';
import { CompilerComponent } from '../compiler/components/compiler/compiler.component';
import { SubmissionResponse } from '../compiler/services/submission.service';

@Component({
  selector: 'app-question-detail',
  standalone: true,
  imports: [CommonModule, DifficultyBadgeComponent, CompilerComponent],
  templateUrl: './question-detail.component.html',
  styleUrl: './question-detail.component.scss',
})
export class QuestionDetailComponent implements OnInit {
  private readonly route = inject(ActivatedRoute);
  private readonly router = inject(Router);
  private readonly questionService = inject(QuestionService);
  private readonly progressService = inject(ProgressService);
  private readonly toast = inject(ToastService);
  private readonly destroyRef = inject(DestroyRef);

  readonly auth = inject(AuthService);

  readonly loading = signal(true);
  readonly question = signal<QuestionDetail | null>(null);

  readonly solutionVisible = signal(false);
  readonly activeTab = signal<'description' | 'solution'>('description');

  readonly marking = signal<ProgressStatus | null>(null);
  readonly currentStatus = signal<ProgressStatus | null>(null);

  readonly isSolved = computed(() => this.currentStatus() === 'SOLVED');

  readonly isAttempted = computed(() => this.currentStatus() === 'ATTEMPTED');

  readonly isBookmarked = computed(() => this.currentStatus() === 'BOOKMARKED');

  ngOnInit(): void {
    this.route.paramMap.pipe(takeUntilDestroyed(this.destroyRef)).subscribe((params) => {
      const id = Number(params.get('id'));

      if (!id || Number.isNaN(id)) {
        this.router.navigate(['/dashboard']);
        return;
      }

      this.loadQuestion(id);
    });
  }

  private loadQuestion(questionId: number): void {
    this.loading.set(true);

    this.solutionVisible.set(false);
    this.activeTab.set('description');

    this.questionService
      .getById(questionId)
      .pipe(takeUntilDestroyed(this.destroyRef))
      .subscribe({
        next: (question) => {
          this.question.set(question);

          if ((question as any).progressStatus) {
            this.currentStatus.set((question as any).progressStatus as ProgressStatus);
          }

          this.loading.set(false);
        },

        error: () => {
          this.loading.set(false);

          this.toast.show('Unable to load question.', 'error');

          this.router.navigate(['/dashboard']);
        },
      });
  }

  revealSolution(): void {
    this.solutionVisible.set(true);
    this.activeTab.set('solution');
  }

  solve(): void {
    const link = this.question()?.externalLink;

    if (!link) {
      this.toast.show('External judge link is not available.', 'error');
      return;
    }

    window.open(link, '_blank', 'noopener,noreferrer');
  }

  mark(status: ProgressStatus): void {
    const question = this.question();

    if (!question) return;

    if (this.marking()) return;

    if (!this.auth.isLoggedIn()) {
      this.router.navigate(['/login']);
      return;
    }

    this.marking.set(status);

    this.progressService
      .markStatus({
        questionId: question.questionId,
        status,
      })
      .pipe(takeUntilDestroyed(this.destroyRef))
      .subscribe({
        next: () => {
          this.marking.set(null);
          this.currentStatus.set(status);

          const message =
            status === 'SOLVED'
              ? 'Marked as solved 🎉'
              : status === 'ATTEMPTED'
                ? 'Marked as attempted'
                : 'Bookmarked successfully';

          this.toast.show(message, 'success');
        },

        error: () => {
          this.marking.set(null);

          this.toast.show('Failed to update progress.', 'error');
        },
      });
  }

  goBack(): void {
    this.router.navigate(['/dashboard']);
  }

  onSubmitted(result: SubmissionResponse): void {
    if (result.progressStatus) {
      this.currentStatus.set(result.progressStatus as ProgressStatus);
    }

    this.toast.show(
      result.status === 'ACCEPTED' ? `✅ ${result.message}` : `❌ ${result.message}`,
      result.status === 'ACCEPTED' ? 'success' : 'error',
    );
  }
}
