import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormBuilder, ReactiveFormsModule, Validators } from '@angular/forms';
import { forkJoin } from 'rxjs';
import { AdminService } from '../../../core/services/admin.service';
import { CompanyService } from '../../../core/services/company.service';
import { TopicService } from '../../../core/services/topic.service';
import { ToastService } from '../../../core/services/toast.service';
import {
  QuestionDetail,
  QuestionRequest,
} from '../../../core/models/question.model';
import { Company } from '../../../core/models/company.model';
import { Topic } from '../../../core/models/topic.model';
import { DifficultyBadgeComponent } from '../../../shared/components/difficulty-badge/difficulty-badge.component';

type FormMode = 'create' | 'edit' | null;

@Component({
  selector: 'app-questions-tab',
  standalone: true,
  imports: [CommonModule, ReactiveFormsModule, DifficultyBadgeComponent],
  styleUrl: '../admin-shared.scss',
  template: `
    <div class="entity-toolbar">
      <button class="btn btn-primary btn-sm" (click)="startCreate()">
        + Add Question
      </button>
    </div>

    @if (mode() !== null) {
      <div class="card form-panel">
        <div class="form-panel-title">
          {{
            mode() === 'create'
              ? 'New question (goes live immediately)'
              : 'Edit question — ' + editingTitle()
          }}
        </div>
        <form [formGroup]="form" (ngSubmit)="save()">
          <div class="field">
            <label>Title</label>
            <input class="input" formControlName="title" />
            @if (form.get('title')?.invalid && form.get('title')?.touched) {
              <span class="field-error">Title is required.</span>
            }
          </div>

          <div class="form-row">
            <div class="field">
              <label>Company</label>
              <select class="select" formControlName="companyId">
                <option [ngValue]="null" disabled>Select a company</option>
                @for (c of companies(); track c.companyId) {
                  <option [value]="c.companyId">{{ c.name }}</option>
                }
              </select>
              @if (
                form.get('companyId')?.invalid && form.get('companyId')?.touched
              ) {
                <span class="field-error">Please select a company.</span>
              }
            </div>
            <div class="field">
              <label>Topic</label>
              <select class="select" formControlName="topicId">
                <option [ngValue]="null" disabled>Select a topic</option>
                @for (t of topics(); track t.topicId) {
                  <option [value]="t.topicId">{{ t.name }}</option>
                }
              </select>
              @if (
                form.get('topicId')?.invalid && form.get('topicId')?.touched
              ) {
                <span class="field-error">Please select a topic.</span>
              }
            </div>
          </div>

          <div class="field">
            <label>Difficulty</label>
            <select class="select" formControlName="difficulty">
              <option value="EASY">Easy</option>
              <option value="MEDIUM">Medium</option>
              <option value="HARD">Hard</option>
            </select>
          </div>

          <div class="field">
            <label>Description</label>
            <textarea
              class="textarea"
              formControlName="description"
              rows="3"
            ></textarea>
            @if (
              form.get('description')?.invalid &&
              form.get('description')?.touched
            ) {
              <span class="field-error">Description is required.</span>
            }
          </div>

          <div class="form-row">
            <div class="field">
              <label>Input format</label>
              <textarea
                class="textarea"
                formControlName="inputFormat"
                rows="2"
              ></textarea>
            </div>
            <div class="field">
              <label>Output format</label>
              <textarea
                class="textarea"
                formControlName="outputFormat"
                rows="2"
              ></textarea>
            </div>
          </div>

          <div class="field">
            <label>Constraints</label>
            <textarea
              class="textarea"
              formControlName="constraints"
              rows="2"
            ></textarea>
          </div>

          <div class="field">
            <label>Solution / explanation</label>
            <textarea
              class="textarea"
              formControlName="solutionText"
              rows="4"
            ></textarea>
            @if (
              form.get('solutionText')?.invalid &&
              form.get('solutionText')?.touched
            ) {
              <span class="field-error"
                >A solution/explanation is required.</span
              >
            }
          </div>

          <div class="field">
            <label>External link (LeetCode / Codeforces / HackerEarth)</label>
            <input
              class="input"
              formControlName="externalLink"
              placeholder="https://leetcode.com/problems/..."
            />
          </div>

          <div class="form-actions">
            <button
              type="button"
              class="btn btn-ghost btn-sm"
              (click)="mode.set(null)"
            >
              Cancel
            </button>
            <button
              type="submit"
              class="btn btn-primary btn-sm"
              [disabled]="saving()"
            >
              @if (saving()) {
                <span class="spinner"></span>
              } @else {
                {{ mode() === 'create' ? 'Create question' : 'Save changes' }}
              }
            </button>
          </div>
        </form>
      </div>
    }

    @if (loading()) {
      <div class="flex-center" style="padding: 60px 0">
        <span class="spinner"></span>
      </div>
    } @else {
      <div class="card entity-list">
        @for (q of questions(); track q.questionId) {
          <div
            class="entity-row"
            style="grid-template-columns: auto 1fr auto auto;"
          >
            <span
              ><app-difficulty-badge
                [difficulty]="q.difficulty"
              ></app-difficulty-badge
            ></span>
            <span>
              <div class="entity-name">{{ q.title }}</div>
              <div class="entity-desc">
                {{ q.topicName }} ·
                {{ q.companies.join(', ') || 'no company linked' }}
              </div>
            </span>
            <span
              class="status-pill"
              [class]="'status-' + q.status.toLowerCase()"
              >{{ q.status }}</span
            >
            <span class="entity-actions">
              <select
                class="select link-select"
                #companySelect
                style="width: auto; padding: 6px 8px; font-size: 12px;"
              >
                <option [ngValue]="null" disabled selected>
                  Select a company to link
                </option>
                @for (c of companies(); track c.companyId) {
                  <option [value]="c.companyId">{{ c.name }}</option>
                }
              </select>
              <button
                class="btn btn-outline btn-sm"
                (click)="linkCompany(q, companySelect.value)"
              >
                Link
              </button>
              <button class="btn btn-outline btn-sm" (click)="startEdit(q)">
                Edit
              </button>
              <button
                class="btn btn-outline btn-sm"
                style="color: var(--hard); border-color: var(--hard);"
                (click)="remove(q)"
              >
                Delete
              </button>
            </span>
          </div>
        } @empty {
          <div class="empty-row">
            No questions in the system yet — click "+ Add Question" above to
            create the first one.
          </div>
        }
      </div>
    }
  `,
  styles: [
    `
      .status-pill {
        font-size: 10.5px;
        font-weight: 700;
        padding: 2px 9px;
        border-radius: 999px;
        white-space: nowrap;
      }
      .status-approved {
        background: var(--easy-soft);
        color: var(--easy);
      }
      .status-pending {
        background: var(--medium-soft);
        color: var(--medium);
      }
      .status-rejected {
        background: var(--hard-soft);
        color: var(--hard);
      }
    `,
  ],
})
export class QuestionsTabComponent implements OnInit {
  private fb = inject(FormBuilder);
  private adminService = inject(AdminService);
  private companyService = inject(CompanyService);
  private topicService = inject(TopicService);
  private toast = inject(ToastService);

  loading = signal(true);
  saving = signal(false);
  questions = signal<QuestionDetail[]>([]);
  companies = signal<Company[]>([]);
  topics = signal<Topic[]>([]);
  mode = signal<FormMode>(null);
  editingId = signal<number | null>(null);
  editingTitle = signal('');

  form = this.fb.group({
    title: ['', Validators.required],
    companyId: [null as number | null],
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
    this.load();
  }

  load(): void {
    this.loading.set(true);
    forkJoin({
      questions: this.adminService.getAllQuestions(),
      companies: this.companyService.getAll(),
      topics: this.topicService.getAll(),
    }).subscribe({
      next: ({ questions, companies, topics }) => {
        this.questions.set(questions);
        this.companies.set(companies);
        this.topics.set(topics);
        this.loading.set(false);
      },
      error: (err) => {
        this.loading.set(false);
        this.toast.show(
          err?.error?.message ||
            'Could not load questions. Check that you are logged in as an admin.',
          'error',
        );
      },
    });
  }

  startCreate(): void {
    this.mode.set('create');
    this.editingId.set(null);
    const companyValidator = this.companies().length
      ? [Validators.required]
      : [];
    this.form.get('companyId')?.setValidators(companyValidator);
    this.form.get('companyId')?.updateValueAndValidity();
    this.form.reset({
      title: '',
      companyId: null,
      topicId: null,
      difficulty: 'EASY',
      description: '',
      inputFormat: '',
      outputFormat: '',
      constraints: '',
      solutionText: '',
      externalLink: '',
    });
  }

  startEdit(q: QuestionDetail): void {
    this.mode.set('edit');
    this.editingId.set(q.questionId);
    this.editingTitle.set(q.title);
    this.form.get('companyId')?.setValidators([Validators.required]);
    this.form.get('companyId')?.updateValueAndValidity();

    // Find the companyId by matching the first linked company name
    let companyId: number | null = null;
    if (q.companies.length > 0) {
      const linkedCompany = this.companies().find(
        (c) => c.name === q.companies[0],
      );
      if (linkedCompany) {
        companyId = linkedCompany.companyId;
      }
    }

    this.form.reset({
      title: q.title,
      companyId: companyId,
      topicId: q.topicId,
      difficulty: q.difficulty,
      description: q.description,
      inputFormat: q.inputFormat || '',
      outputFormat: q.outputFormat || '',
      constraints: q.constraints || '',
      solutionText: q.solutionText,
      externalLink: q.externalLink || '',
    });
  }

  save(): void {
    if (this.form.invalid) {
      this.form.markAllAsTouched();
      return;
    }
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

    this.saving.set(true);

    if (this.mode() === 'create') {
      this.adminService.createQuestion(payload).subscribe({
        next: () => {
          this.toast.show(
            'Question created and is live immediately.',
            'success',
          );
          this.saving.set(false);
          this.mode.set(null);
          this.load();
        },
        error: (err) => {
          this.saving.set(false);
          this.toast.show(
            err?.error?.message || 'Could not create this question.',
            'error',
          );
        },
      });
      return;
    }

    const id = this.editingId();
    if (!id) {
      this.saving.set(false);
      return;
    }
    this.adminService.updateQuestion(id, payload).subscribe({
      next: () => {
        this.toast.show('Question updated.', 'success');
        this.saving.set(false);
        this.mode.set(null);
        this.load();
      },
      error: (err) => {
        this.saving.set(false);
        this.toast.show(
          err?.error?.message || 'Could not save changes.',
          'error',
        );
      },
    });
  }

  linkCompany(q: QuestionDetail, companyIdStr: string): void {
    const companyId = Number(companyIdStr);
    if (!companyId) return;
    this.adminService.linkCompany(q.questionId, companyId).subscribe({
      next: () => {
        this.toast.show('Company linked to this question.', 'success');
        this.load();
      },
      error: (err) =>
        this.toast.show(
          err?.error?.message || 'Could not link that company.',
          'error',
        ),
    });
  }

  remove(q: QuestionDetail): void {
    if (!confirm(`Delete "${q.title}"? This cannot be undone.`)) return;
    this.adminService.deleteQuestion(q.questionId).subscribe({
      next: () => {
        this.toast.show('Question deleted.', 'success');
        this.questions.update((list) =>
          list.filter((x) => x.questionId !== q.questionId),
        );
      },
      error: (err) =>
        this.toast.show(
          err?.error?.message || 'Could not delete this question.',
          'error',
        ),
    });
  }
}
