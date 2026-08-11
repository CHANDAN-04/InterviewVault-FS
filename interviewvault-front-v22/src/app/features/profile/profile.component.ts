import { Component, OnInit, inject, signal, computed } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router } from '@angular/router';
import { forkJoin } from 'rxjs';
import { AuthService } from '../../core/services/auth.service';
import { ProgressService } from '../../core/services/progress.service';
import { ProgressEntry, ProgressStatus, ProgressSummary } from '../../core/models/progress.model';

type FilterTab = 'ALL' | ProgressStatus;

@Component({
  selector: 'app-profile',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './profile.component.html',
  styleUrl: './profile.component.scss',
})
export class ProfileComponent implements OnInit {
  auth = inject(AuthService);
  private progressService = inject(ProgressService);
  private router = inject(Router);

  loading = signal(true);
  summary = signal<ProgressSummary | null>(null);
  entries = signal<ProgressEntry[]>([]);
  activeFilter = signal<FilterTab>('ALL');

  filteredEntries = computed(() => {
    const filter = this.activeFilter();
    const list = this.entries();
    return filter === 'ALL' ? list : list.filter((e) => e.status === filter);
  });

  ngOnInit(): void {
    forkJoin({
      summary: this.progressService.getSummary(),
      entries: this.progressService.getMyProgress(),
    }).subscribe({
      next: ({ summary, entries }) => {
        this.summary.set(summary);
        this.entries.set(
          [...entries].sort((a, b) => new Date(b.updatedAt).getTime() - new Date(a.updatedAt).getTime())
        );
        this.loading.set(false);
      },
      error: () => this.loading.set(false),
    });
  }

  setFilter(f: FilterTab): void {
    this.activeFilter.set(f);
  }

  viewQuestion(questionId: number): void {
    this.router.navigate(['/question', questionId]);
  }

  initials(name: string | undefined): string {
    if (!name) return '?';
    const parts = name.trim().split(/\s+/);
    const first = parts[0]?.[0] ?? '';
    const last = parts.length > 1 ? parts[parts.length - 1]?.[0] ?? '' : '';
    return (first + last).toUpperCase();
  }

  statusIcon(status: ProgressStatus): string {
    return status === 'SOLVED' ? '✅' : status === 'ATTEMPTED' ? '🕓' : '🔖';
  }
}
