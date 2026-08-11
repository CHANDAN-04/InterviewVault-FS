import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule, Location } from '@angular/common';
import { ActivatedRoute, Router } from '@angular/router';
import { forkJoin } from 'rxjs';
import { CompanyService } from '../../core/services/company.service';
import { QuestionService } from '../../core/services/question.service';
import { Company } from '../../core/models/company.model';
import { Difficulty, QuestionSummary, TopicGroup } from '../../core/models/question.model';
import { DifficultyBadgeComponent } from '../../shared/components/difficulty-badge/difficulty-badge.component';

const difficultyRank: Record<Difficulty, number> = {
  EASY: 1,
  MEDIUM: 2,
  HARD: 3,
};

function sortQuestionsForDisplay(questions: QuestionSummary[]): QuestionSummary[] {
  return [...questions].sort((a, b) => {
    const byDifficulty = difficultyRank[a.difficulty] - difficultyRank[b.difficulty];
    if (byDifficulty !== 0) return byDifficulty;
    return a.title.localeCompare(b.title, undefined, { sensitivity: 'base' });
  });
}

function buildTopicGroups(questions: QuestionSummary[]): TopicGroup[] {
  const map = new Map<string, TopicGroup>();
  for (const q of questions) {
    if (!map.has(q.topicName)) {
      map.set(q.topicName, { topicName: q.topicName, easy: [], medium: [], hard: [], all: [], total: 0 });
    }
    const group = map.get(q.topicName)!;
    if (q.difficulty === 'EASY') group.easy.push(q);
    else if (q.difficulty === 'MEDIUM') group.medium.push(q);
    else group.hard.push(q);
    group.total++;
  }
  for (const group of map.values()) {
    group.easy = sortQuestionsForDisplay(group.easy);
    group.medium = sortQuestionsForDisplay(group.medium);
    group.hard = sortQuestionsForDisplay(group.hard);
    group.all = [...group.easy, ...group.medium, ...group.hard];
  }
  return Array.from(map.values()).sort((a, b) => b.total - a.total);
}

@Component({
  selector: 'app-company-questions',
  standalone: true,
  imports: [CommonModule, DifficultyBadgeComponent],
  templateUrl: './company-questions.component.html',
  styleUrl: './company-questions.component.scss',
})
export class CompanyQuestionsComponent implements OnInit {
  private route = inject(ActivatedRoute);
  private router = inject(Router);
  private location = inject(Location);
  private companyService = inject(CompanyService);
  private questionService = inject(QuestionService);

  loading = signal(true);
  company = signal<Company | null>(null);
  topicGroups = signal<TopicGroup[]>([]);
  expanded = signal<Set<string>>(new Set());
  totalQuestions = signal(0);

  ngOnInit(): void {
    this.route.paramMap.subscribe((params) => {
      const id = Number(params.get('id'));
      if (id) this.load(id);
    });
  }

  private load(companyId: number): void {
    this.loading.set(true);
    forkJoin({
      company: this.companyService.getById(companyId),
      questions: this.questionService.getByCompany(companyId),
    }).subscribe({
      next: ({ company, questions }) => {
        this.company.set(company);
        const groups = buildTopicGroups(questions);
        this.topicGroups.set(groups);
        this.totalQuestions.set(questions.length);
        // Open the first topic by default, Striver-sheet style.
        if (groups.length > 0) {
          this.expanded.set(new Set([groups[0].topicName]));
        }
        this.loading.set(false);
      },
      error: () => this.loading.set(false),
    });
  }

  toggleTopic(topicName: string): void {
    this.expanded.update((set) => {
      const next = new Set(set);
      next.has(topicName) ? next.delete(topicName) : next.add(topicName);
      return next;
    });
  }

  isExpanded(topicName: string): boolean {
    return this.expanded().has(topicName);
  }

  viewQuestion(questionId: number): void {
    this.router.navigate(['/question', questionId]);
  }

  goBack(): void {
    if (window.history.length > 1) {
      this.location.back();
      return;
    }
    this.router.navigate(['/dashboard']);
  }

  solve(event: MouseEvent, link: string | null): void {
    event.stopPropagation();
    if (link) {
      window.open(link, '_blank', 'noopener');
    }
  }

  companyInitial(name: string | undefined): string {
    return name ? name.charAt(0).toUpperCase() : '?';
  }
}
