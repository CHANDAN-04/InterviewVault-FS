import { Component, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router } from '@angular/router';
import { forkJoin } from 'rxjs';
import { AuthService } from '../../core/services/auth.service';
import { CompanyService } from '../../core/services/company.service';
import { QuestionService } from '../../core/services/question.service';
import { ProgressService } from '../../core/services/progress.service';
import { Company } from '../../core/models/company.model';
import { QuestionSummary } from '../../core/models/question.model';
import { ProgressSummary } from '../../core/models/progress.model';
import { DifficultyBadgeComponent } from '../../shared/components/difficulty-badge/difficulty-badge.component';

function shuffle<T>(arr: T[]): T[] {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}

@Component({
  selector: 'app-dashboard',
  standalone: true,
  imports: [CommonModule, DifficultyBadgeComponent],
  templateUrl: './dashboard.component.html',
  styleUrl: './dashboard.component.scss',
})
export class DashboardComponent implements OnInit {
  private readonly defaultVisibleCompanies = 3;

  private auth = inject(AuthService);
  private companyService = inject(CompanyService);
  private questionService = inject(QuestionService);
  private progressService = inject(ProgressService);
  private router = inject(Router);

  currentUser = this.auth.currentUser;
  loading = signal(true);
  companies = signal<Company[]>([]);
  showAllCompanies = signal(false);
  shuffledQuestions = signal<QuestionSummary[]>([]);
  summary = signal<ProgressSummary | null>(null);
  visibleCompanies = computed(() => {
    const allCompanies = this.companies();
    return this.showAllCompanies()
      ? allCompanies
      : allCompanies.slice(0, this.defaultVisibleCompanies);
  });
  hasMoreCompanies = computed(() => this.companies().length > this.defaultVisibleCompanies);

  ngOnInit(): void {
    forkJoin({
      companies: this.companyService.getAll(),
      questions: this.questionService.getAll(),
      summary: this.progressService.getSummary(),
    }).subscribe({
      next: ({ companies, questions, summary }) => {
        this.companies.set(companies);
        this.shuffledQuestions.set(shuffle(questions));
        this.summary.set(summary);
        this.loading.set(false);
      },
      error: () => this.loading.set(false),
    });
  }

  reshuffle(): void {
    this.shuffledQuestions.update((qs) => shuffle(qs));
  }

  goToCompany(companyId: number): void {
    this.router.navigate(['/company', companyId]);
  }

  goToQuestion(questionId: number): void {
    this.router.navigate(['/question', questionId]);
  }

  toggleCompanies(): void {
    this.showAllCompanies.update((showAll) => !showAll);
  }

  companyInitial(name: string): string {
    return name.charAt(0).toUpperCase();
  }
}
