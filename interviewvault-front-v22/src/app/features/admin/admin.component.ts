import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { AdminService } from '../../core/services/admin.service';
import { PendingTabComponent } from './tabs/pending-tab.component';
import { CompaniesTabComponent } from './tabs/companies-tab.component';
import { TopicsTabComponent } from './tabs/topics-tab.component';
import { QuestionsTabComponent } from './tabs/questions-tab.component';

type AdminTab = 'pending' | 'companies' | 'topics' | 'questions';

@Component({
  selector: 'app-admin',
  standalone: true,
  imports: [CommonModule, PendingTabComponent, CompaniesTabComponent, TopicsTabComponent, QuestionsTabComponent],
  styleUrl: './admin-shared.scss',
  template: `
    <div class="container admin-page page-motion">
      <div class="admin-header">
        <h1>Admin Console</h1>
        <p class="text-muted">Curate companies, topics, and the question bank.</p>
      </div>

      <div class="admin-tabs">
        <button class="admin-tab" [class.active]="tab() === 'pending'" (click)="tab.set('pending')">
          Pending Approvals
          @if (pendingCount() > 0) { <span class="count-pill">{{ pendingCount() }}</span> }
        </button>
        <button class="admin-tab" [class.active]="tab() === 'companies'" (click)="tab.set('companies')">Companies</button>
        <button class="admin-tab" [class.active]="tab() === 'topics'" (click)="tab.set('topics')">Topics</button>
        <button class="admin-tab" [class.active]="tab() === 'questions'" (click)="tab.set('questions')">All Questions</button>
      </div>

      @switch (tab()) {
        @case ('pending') { <app-pending-tab (pendingCountChange)="pendingCount.set($event)"></app-pending-tab> }
        @case ('companies') { <app-companies-tab></app-companies-tab> }
        @case ('topics') { <app-topics-tab></app-topics-tab> }
        @case ('questions') { <app-questions-tab></app-questions-tab> }
      }
    </div>
  `,
})
export class AdminComponent implements OnInit {
  private adminService = inject(AdminService);

  tab = signal<AdminTab>('pending');
  pendingCount = signal(0);

  ngOnInit(): void {
    this.adminService.getPendingQuestions().subscribe({
      next: (list) => this.pendingCount.set(list.length),
      error: () => this.pendingCount.set(0),
    });
  }
}
