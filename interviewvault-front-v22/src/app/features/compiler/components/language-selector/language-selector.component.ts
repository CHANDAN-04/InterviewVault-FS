/**
 * Language Selector Component
 * Dropdown to select programming language
 */

import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { SUPPORTED_LANGUAGES, LANGUAGE_CONFIGS } from '../../constants/language.constants';
import { CompilerService } from '../../services/compiler.service';

@Component({
  selector: 'app-language-selector',
  standalone: true,
  imports: [CommonModule],
  template: `
    <div class="language-selector">
      <label for="language-select" class="selector-label">Language:</label>
      <select
        id="language-select"
        class="language-select"
        [value]="compilerService.selectedLanguage()"
        (change)="onLanguageChange($event)"
      >
        @for (lang of supportedLanguages; track lang) {
          <option [value]="lang">
            {{ languageConfig(lang).name }} ({{ languageConfig(lang).version }})
          </option>
        }
      </select>
    </div>
  `,
  styles: [
    `
      .language-selector {
        display: flex;
        align-items: center;
        gap: 10px;
      }

      .selector-label {
        font-size: 13px;
        font-weight: 600;
        color: var(--text-secondary);
        white-space: nowrap;
      }

      .language-select {
        padding: 8px 12px;
        border-radius: var(--radius-md);
        background: var(--bg-secondary);
        border: 1px solid var(--border-color);
        color: var(--text-primary);
        font-size: 13px;
        font-family: var(--font-sans);
        cursor: pointer;
        transition: all 0.15s ease;
        min-width: 150px;

        &:hover {
          border-color: var(--border-color-strong);
          background: var(--bg-tertiary);
        }

        &:focus {
          outline: none;
          border-color: var(--accent);
          box-shadow: 0 0 0 2px var(--accent-soft);
        }

        option {
          background: var(--bg-primary);
          color: var(--text-primary);
        }
      }
    `,
  ],
})
export class LanguageSelectorComponent {
  protected compilerService = inject(CompilerService);
  protected supportedLanguages = SUPPORTED_LANGUAGES;

  languageConfig(lang: string) {
    return LANGUAGE_CONFIGS[lang as keyof typeof LANGUAGE_CONFIGS];
  }

  onLanguageChange(event: Event): void {
    const target = event.target as HTMLSelectElement;
    this.compilerService.setLanguage(target.value as any);
  }
}
