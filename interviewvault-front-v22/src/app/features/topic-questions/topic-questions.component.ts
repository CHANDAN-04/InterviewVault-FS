import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ActivatedRoute, Router } from '@angular/router';
import { TopicService } from '../../core/services/topic.service';
import { QuestionService } from '../../core/services/question.service';
import { Topic } from '../../core/models/topic.model';
import { Difficulty, QuestionSummary } from '../../core/models/question.model';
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

@Component({
  selector: 'app-topic-questions',
  standalone: true,
  imports: [CommonModule, DifficultyBadgeComponent],
  templateUrl: './topic-questions.component.html',
  styleUrl: '../company-questions/company-questions.component.scss',
})
export class TopicQuestionsComponent implements OnInit {
  private route = inject(ActivatedRoute);
  private router = inject(Router);
  private topicService = inject(TopicService);
  private questionService = inject(QuestionService);

  loading = signal(true);
  topic = signal<Topic | null>(null);
  questions = signal<QuestionSummary[]>([]);

  ngOnInit(): void {
    this.route.paramMap.subscribe((params) => {
      const id = Number(params.get('id'));
      if (id) this.load(id);
    });
  }

  private load(topicId: number): void {
    this.loading.set(true);
    this.topicService.getAll().subscribe((topics) => {
      this.topic.set(topics.find((t) => t.topicId === topicId) ?? null);
    });
    this.questionService.getByTopic(topicId).subscribe({
      next: (qs) => {
        this.questions.set(sortQuestionsForDisplay(qs));
        this.loading.set(false);
      },
      error: () => this.loading.set(false),
    });
  }

  viewQuestion(questionId: number): void {
    this.router.navigate(['/question', questionId]);
  }

  solve(event: MouseEvent, link: string | null): void {
    event.stopPropagation();
    if (link) window.open(link, '_blank', 'noopener');
  }
}
