import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormBuilder, ReactiveFormsModule, Validators } from '@angular/forms';
import { TopicService } from '../../../core/services/topic.service';
import { AdminService } from '../../../core/services/admin.service';
import { ToastService } from '../../../core/services/toast.service';
import { Topic } from '../../../core/models/topic.model';

@Component({
  selector: 'app-topics-tab',
  standalone: true,
  imports: [CommonModule, ReactiveFormsModule],
  styleUrl: '../admin-shared.scss',
  template: `
    <div class="entity-toolbar">
      <button class="btn btn-primary btn-sm" (click)="startAdd()">+ Add Topic</button>
    </div>

    @if (formOpen()) {
      <div class="card form-panel">
        <div class="form-panel-title">{{ editingId() ? 'Edit topic' : 'New topic' }}</div>
        <form [formGroup]="form" (ngSubmit)="save()">
          <div class="field">
            <label>Topic name</label>
            <input class="input" formControlName="name" placeholder="e.g. Dynamic Programming" />
            @if (form.get('name')?.invalid && form.get('name')?.touched) {
              <span class="field-error">Name is required.</span>
            }
          </div>
          <div class="field">
            <label>Description (optional)</label>
            <textarea class="textarea" formControlName="description" rows="2" placeholder="Brief note about this topic..."></textarea>
          </div>
          <div class="form-actions">
            <button type="button" class="btn btn-ghost btn-sm" (click)="cancel()">Cancel</button>
            <button type="submit" class="btn btn-primary btn-sm" [disabled]="saving()">
              @if (saving()) { <span class="spinner"></span> } @else { Save }
            </button>
          </div>
        </form>
      </div>
    }

    @if (loading()) {
      <div class="flex-center" style="padding: 60px 0"><span class="spinner"></span></div>
    } @else {
      <div class="card entity-list">
        @for (t of topics(); track t.topicId) {
          <div class="entity-row">
            <span class="entity-name"># {{ t.name }}</span>
            <span class="entity-desc">{{ t.description || '—' }}</span>
            <span class="entity-actions">
              <button class="btn btn-outline btn-sm" (click)="startEdit(t)">Edit</button>
              <button class="btn btn-outline btn-sm" style="color: var(--hard); border-color: var(--hard);" (click)="remove(t)">Delete</button>
            </span>
          </div>
        }
        @empty {
          <div class="empty-row">No topics yet — add the first one above.</div>
        }
      </div>
    }
  `,
})
export class TopicsTabComponent implements OnInit {
  private fb = inject(FormBuilder);
  private topicService = inject(TopicService);
  private adminService = inject(AdminService);
  private toast = inject(ToastService);

  loading = signal(true);
  saving = signal(false);
  topics = signal<Topic[]>([]);
  formOpen = signal(false);
  editingId = signal<number | null>(null);

  form = this.fb.group({
    name: ['', Validators.required],
    description: [''],
  });

  ngOnInit(): void {
    this.load();
  }

  load(): void {
    this.loading.set(true);
    this.topicService.getAll().subscribe({
      next: (list) => {
        this.topics.set(list);
        this.loading.set(false);
      },
      error: (err) => {
        this.loading.set(false);
        this.toast.show(err?.error?.message || 'Could not load topics.', 'error');
      },
    });
  }

  startAdd(): void {
    this.editingId.set(null);
    this.form.reset({ name: '', description: '' });
    this.formOpen.set(true);
  }

  startEdit(t: Topic): void {
    this.editingId.set(t.topicId);
    this.form.reset({ name: t.name, description: t.description || '' });
    this.formOpen.set(true);
  }

  cancel(): void {
    this.formOpen.set(false);
  }

  save(): void {
    if (this.form.invalid) {
      this.form.markAllAsTouched();
      return;
    }
    this.saving.set(true);
    const payload = this.form.getRawValue() as { name: string; description: string };
    const id = this.editingId();

    const request$ = id ? this.adminService.updateTopic(id, payload) : this.adminService.createTopic(payload);

    request$.subscribe({
      next: () => {
        this.toast.show(id ? 'Topic updated.' : 'Topic added.', 'success');
        this.saving.set(false);
        this.formOpen.set(false);
        this.load();
      },
      error: (err) => {
        this.saving.set(false);
        this.toast.show(err?.error?.message || 'Could not save this topic.', 'error');
      },
    });
  }

  remove(t: Topic): void {
    if (!confirm(`Delete topic "${t.name}"? This cannot be undone.`)) return;
    this.adminService.deleteTopic(t.topicId).subscribe({
      next: () => {
        this.toast.show('Topic deleted.', 'success');
        this.topics.update((list) => list.filter((x) => x.topicId !== t.topicId));
      },
      error: (err) => this.toast.show(err?.error?.message || 'Could not delete this topic.', 'error'),
    });
  }
}
