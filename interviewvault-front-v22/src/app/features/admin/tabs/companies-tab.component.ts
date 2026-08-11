import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormBuilder, ReactiveFormsModule, Validators } from '@angular/forms';
import { CompanyService } from '../../../core/services/company.service';
import { AdminService } from '../../../core/services/admin.service';
import { ToastService } from '../../../core/services/toast.service';
import { Company } from '../../../core/models/company.model';

@Component({
  selector: 'app-companies-tab',
  standalone: true,
  imports: [CommonModule, ReactiveFormsModule],
  styleUrl: '../admin-shared.scss',
  template: `
    <div class="entity-toolbar">
      <button class="btn btn-primary btn-sm" (click)="startAdd()">+ Add Company</button>
    </div>

    @if (formOpen()) {
      <div class="card form-panel">
        <div class="form-panel-title">{{ editingId() ? 'Edit company' : 'New company' }}</div>
        <form [formGroup]="form" (ngSubmit)="save()">
          <div class="field">
            <label>Company name</label>
            <input class="input" formControlName="name" placeholder="e.g. Amazon" />
            @if (form.get('name')?.invalid && form.get('name')?.touched) {
              <span class="field-error">Name is required.</span>
            }
          </div>
          <div class="field">
            <label>Logo URL (optional)</label>
            <input class="input" formControlName="logoUrl" placeholder="https://..." />
          </div>
          <div class="field">
            <label>Description (optional)</label>
            <textarea class="textarea" formControlName="description" rows="3" placeholder="Short note about this company's interview process..."></textarea>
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
        @for (c of companies(); track c.companyId) {
          <div class="entity-row">
            <span class="entity-name">{{ c.name }}</span>
            <span class="entity-desc">{{ c.description || '—' }}</span>
            <span class="entity-actions">
              <button class="btn btn-outline btn-sm" (click)="startEdit(c)">Edit</button>
              <button class="btn btn-outline btn-sm" style="color: var(--hard); border-color: var(--hard);" (click)="remove(c)">Delete</button>
            </span>
          </div>
        }
        @empty {
          <div class="empty-row">No companies yet — add the first one above.</div>
        }
      </div>
    }
  `,
})
export class CompaniesTabComponent implements OnInit {
  private fb = inject(FormBuilder);
  private companyService = inject(CompanyService);
  private adminService = inject(AdminService);
  private toast = inject(ToastService);

  loading = signal(true);
  saving = signal(false);
  companies = signal<Company[]>([]);
  formOpen = signal(false);
  editingId = signal<number | null>(null);

  form = this.fb.group({
    name: ['', Validators.required],
    logoUrl: [''],
    description: [''],
  });

  ngOnInit(): void {
    this.load();
  }

  load(): void {
    this.loading.set(true);
    this.companyService.getAll().subscribe({
      next: (list) => {
        this.companies.set(list);
        this.loading.set(false);
      },
      error: (err) => {
        this.loading.set(false);
        this.toast.show(err?.error?.message || 'Could not load companies.', 'error');
      },
    });
  }

  startAdd(): void {
    this.editingId.set(null);
    this.form.reset({ name: '', logoUrl: '', description: '' });
    this.formOpen.set(true);
  }

  startEdit(c: Company): void {
    this.editingId.set(c.companyId);
    this.form.reset({ name: c.name, logoUrl: c.logoUrl || '', description: c.description || '' });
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
    const payload = this.form.getRawValue() as { name: string; logoUrl: string; description: string };
    const id = this.editingId();

    const request$ = id ? this.adminService.updateCompany(id, payload) : this.adminService.createCompany(payload);

    request$.subscribe({
      next: () => {
        this.toast.show(id ? 'Company updated.' : 'Company added.', 'success');
        this.saving.set(false);
        this.formOpen.set(false);
        this.load();
      },
      error: (err) => {
        this.saving.set(false);
        this.toast.show(err?.error?.message || 'Could not save this company.', 'error');
      },
    });
  }

  remove(c: Company): void {
    if (!confirm(`Delete "${c.name}"? This cannot be undone.`)) return;
    this.adminService.deleteCompany(c.companyId).subscribe({
      next: () => {
        this.toast.show('Company deleted.', 'success');
        this.companies.update((list) => list.filter((x) => x.companyId !== c.companyId));
      },
      error: (err) => this.toast.show(err?.error?.message || 'Could not delete this company.', 'error'),
    });
  }
}
