import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { environment } from '../../../../environments/environment';

export interface TestCase {
  testCaseId: number;
  displayOrder: number;
  input: string;
  expectedOutput: string;
  explanation?: string;
}

@Injectable({ providedIn: 'root' })
export class TestCaseService {
  constructor(private http: HttpClient) {}

  getPublicTestCases(questionId: number): Observable<TestCase[]> {
    return this.http.get<TestCase[]>(`${environment.apiUrl}/questions/${questionId}/test-cases`);
  }
}
