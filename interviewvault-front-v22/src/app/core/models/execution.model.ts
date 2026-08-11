export interface RunRequest {
  language: string;

  sourceCode: string;

  stdin: string;
}

export interface RunResponse {
  stdout: string;

  stderr: string;

  compileOutput: string;

  status: 'SUCCESS' | 'COMPILATION_ERROR' | 'RUNTIME_ERROR' | 'TIME_LIMIT_EXCEEDED';

  executionTime: number;

  memory: number;
}

export interface SubmitResponse {
  verdict: string;

  passed: number;

  total: number;

  executionTime: number;

  memory: number;
}
