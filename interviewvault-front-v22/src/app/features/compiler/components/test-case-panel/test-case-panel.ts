import { Component, Input, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';

import { TestCase, TestCaseService } from '../../services/test-case.service';

@Component({
  selector: 'app-test-case-panel',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './test-case-panel.html',
  styleUrls: ['./test-case-panel.scss'],
})
export class TestCasePanel implements OnInit {
  @Input({ required: true })
  questionId!: number;

  private service = inject(TestCaseService);

  testCases = signal<TestCase[]>([]);

  selectedIndex = signal(0);

  loading = signal(true);

  ngOnInit(): void {
    this.loadTestCases();
  }

  loadTestCases(): void {
    this.loading.set(true);

    this.service.getPublicTestCases(this.questionId).subscribe({
      next: (cases) => {
        this.testCases.set(cases);
        this.loading.set(false);
      },
      error: () => {
        this.loading.set(false);
      },
    });
  }

  select(index: number): void {
    this.selectedIndex.set(index);
  }

  current(): TestCase | undefined {
    return this.testCases()[this.selectedIndex()];
  }
}
