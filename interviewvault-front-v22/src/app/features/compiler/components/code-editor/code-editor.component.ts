import { Component, effect, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

import { MonacoEditorModule } from 'ngx-monaco-editor-v2';
import type { editor } from 'monaco-editor';

import { CompilerService } from '../../services/compiler.service';

@Component({
  selector: 'app-code-editor',
  standalone: true,
  imports: [CommonModule, FormsModule, MonacoEditorModule],
  template: `
    <div class="editor-wrapper">
      <ngx-monaco-editor
        class="editor"
        [options]="editorOptions"
        [ngModel]="code"
        (ngModelChange)="onCodeChange($event)"
      >
      </ngx-monaco-editor>

      @if (compilerService.isRunning()) {
        <div class="editor-overlay">
          <div class="spinner"></div>
        </div>
      }
    </div>
  `,
  styles: [
    `
      .editor-wrapper {
        position: relative;
        width: 100%;
        height: 100%;
        min-height: 500px;
        border-radius: var(--radius-md);
        overflow: hidden;
        border: 1px solid var(--border-color);
      }

      .editor {
        width: 100%;
        height: 100%;
      }

      .editor-overlay {
        position: absolute;
        inset: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        background: rgba(0, 0, 0, 0.45);
        z-index: 100;
      }

      .spinner {
        width: 34px;
        height: 34px;
        border-radius: 50%;
        border: 3px solid #555;
        border-top: 3px solid #4f8cff;
        animation: spin 0.8s linear infinite;
      }

      @keyframes spin {
        to {
          transform: rotate(360deg);
        }
      }
    `,
  ],
})
export class CodeEditorComponent {
  protected readonly compilerService = inject(CompilerService);

  get code(): string {
    return this.compilerService.code();
  }

  editorOptions: editor.IStandaloneEditorConstructionOptions = {
    theme: 'vs-dark',
    language: this.compilerService.selectedLanguage(),

    automaticLayout: true,

    minimap: {
      enabled: false,
    },

    fontSize: 14,
    fontFamily: 'JetBrains Mono, Consolas, monospace',

    roundedSelection: true,
    scrollBeyondLastLine: false,

    wordWrap: 'on',

    tabSize: 4,
    insertSpaces: true,

    bracketPairColorization: {
      enabled: true,
    },

    guides: {
      indentation: true,
    },

    formatOnPaste: true,
    formatOnType: true,
  };

  constructor() {
    effect(() => {
      const selectedLanguage = this.compilerService.selectedLanguage();
      if (this.editorOptions.language !== selectedLanguage) {
        this.editorOptions = {
          ...this.editorOptions,
          language: selectedLanguage,
        };
      }
    });
  }

  onCodeChange(value: unknown): void {
    if (typeof value !== 'string') {
      return;
    }

    this.compilerService.updateCode(value);
  }
}
