import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { environment } from '../../../../environments/environment';

export interface SubmitCodeRequest {
  language: string;
  sourceCode: string;
  questionId: number;
  stdin: string;
}

export interface SubmissionResponse {
  submissionId: number;
  status: 'ACCEPTED' | 'REJECTED' | 'RUNNING' | 'PENDING';
  message: string; // e.g. "Passed 3 / 5"
  passedCount: number;
  totalTests: number;
  executionTime?: number;
  memoryUsed?: number;
  progressStatus?: string;
  submittedAt: string;
}

@Injectable({ providedIn: 'root' })
export class SubmissionService {
  private readonly url = `${environment.apiUrl}/submissions`;

  constructor(private http: HttpClient) {}

  submit(request: SubmitCodeRequest): Observable<SubmissionResponse> {
    return this.http.post<SubmissionResponse>(`${this.url}/submit`, request);
  }
}
