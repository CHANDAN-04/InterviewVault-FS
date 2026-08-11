import { Component, Input } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Difficulty } from '../../../core/models/question.model';

@Component({
  selector: 'app-difficulty-badge',
  standalone: true,
  imports: [CommonModule],
  template: `<span class="badge" [ngClass]="cssClass">{{ difficulty }}</span>`,
})
export class DifficultyBadgeComponent {
  @Input({ required: true }) difficulty!: Difficulty;

  get cssClass(): string {
    switch (this.difficulty) {
      case 'EASY': return 'badge-easy';
      case 'MEDIUM': return 'badge-medium';
      case 'HARD': return 'badge-hard';
      default: return '';
    }
  }
}
