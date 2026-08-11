import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormBuilder, ReactiveFormsModule, Validators } from '@angular/forms';
import { Router } from '@angular/router';
import { forkJoin } from 'rxjs';
import { CompanyService } from '../../core/services/company.service';
import { TopicService } from '../../core/services/topic.service';
import { QuestionService } from '../../core/services/question.service';
import { ToastService } from '../../core/services/toast.service';
import { Company } from '../../core/models/company.model';
import { Topic } from '../../core/models/topic.model';
import { QuestionRequest } from '../../core/models/question.model';

function sortByName<T extends { name: string }>(items: T[]): T[] {
  return [...items].sort((a, b) => a.name.localeCompare(b.name, undefined, { sensitivity: 'base' }));
}

@Component({
  selector: 'app-submit-question',
  standalone: true,
  imports: [CommonModule, ReactiveFormsModule],
  templateUrl: './submit-question.component.html',
  styleUrl: './submit-question.component.scss',
})
export class SubmitQuestionComponent implements OnInit {
  private fb = inject(FormBuilder);
  private companyService = inject(CompanyService);
  private topicService = inject(TopicService);
  private questionService = inject(QuestionService);
  private toast = inject(ToastService);
  private router = inject(Router);

  loading = signal(true);
  submitting = signal(false);
  companies = signal<Company[]>([]);
  topics = signal<Topic[]>([]);

  form = this.fb.group({
    title: ['', Validators.required],
    companyId: [null as number | null, Validators.required],
    topicId: [null as number | null, Validators.required],
    difficulty: ['EASY', Validators.required],
    description: ['', Validators.required],
    inputFormat: [''],
    outputFormat: [''],
    constraints: [''],
    solutionText: ['', Validators.required],
    externalLink: [''],
  });

  ngOnInit(): void {
    forkJoin({
      companies: this.companyService.getAll(),
      topics: this.topicService.getAll(),
    }).subscribe({
      next: ({ companies, topics }) => {
        this.companies.set(sortByName(companies));
        this.topics.set(sortByName(topics));
        this.loading.set(false);
      },
      error: () => this.loading.set(false),
    });
  }

  submit(): void {
    if (this.form.invalid) {
      this.form.markAllAsTouched();
      this.toast.show('Please fill in all required fields.', 'error');
      return;
    }

    this.submitting.set(true);
    const raw = this.form.getRawValue();
    const payload: QuestionRequest = {
      title: raw.title!,
      companyId: Number(raw.companyId),
      topicId: Number(raw.topicId),
      difficulty: raw.difficulty as any,
      description: raw.description!,
      inputFormat: raw.inputFormat || undefined,
      outputFormat: raw.outputFormat || undefined,
      constraints: raw.constraints || undefined,
      solutionText: raw.solutionText!,
      externalLink: raw.externalLink || undefined,
    };

    this.questionService.submit(payload).subscribe({
      next: () => {
        this.submitting.set(false);
        this.toast.show('Thanks! Your question was submitted and is pending admin review.', 'success');
        this.router.navigate(['/dashboard']);
      },
      error: (err) => {
        this.submitting.set(false);
        this.toast.show(err?.error?.message || 'Could not submit your question. Please try again.', 'error');
      },
    });
  }
}
