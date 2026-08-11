/**
 * Compiler Models
 * Mirrors Spring Boot Compiler & Submission DTOs.
 */

export type ProgrammingLanguage = 'java' | 'python' | 'cpp' | 'c';

export type SupportedLanguage = ProgrammingLanguage;

export interface LanguageConfig {
  id: ProgrammingLanguage;
  name: string;
  extension: string;
  version: string;
  placeholder: string;
}

export interface RunCodeRequest {
  questionId: number;
  language: ProgrammingLanguage;
  sourceCode: string;
  stdin?: string;
}

export interface RunCodeResponse {
  status: string;
  stdout: string;
  stderr: string;
  exitCode: number;
  signal?: string;
  executionTime: number;
  memoryUsed: number;
  progressUpdated: boolean;
  progressStatus: string;
}

export interface SubmissionRequest {
  questionId: number;
  language: ProgrammingLanguage;
  sourceCode: string;
}

export interface SubmissionResponse {
  submissionId: number;
  status: string;
  passedTestCases: number;
  totalTestCases: number;
  executionTime: number;
  memoryUsed: number;
}

export interface TestCase {
  testCaseId: number;
  input: string;
  expectedOutput: string;
  isPublic: boolean;
  displayOrder: number;
}

export interface CompilerState {
  selectedLanguage: ProgrammingLanguage;
  code: string;
  stdin: string;
  stdout: string;
  stderr: string;
  isRunning: boolean;
  isFullscreen: boolean;
  executionTime: number;
  memoryUsed: number;
  hasError: boolean;
}
