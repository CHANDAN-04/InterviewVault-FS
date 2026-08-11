import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { environment } from '../../../environments/environment';
import { ProgressEntry, ProgressRequest, ProgressSummary } from '../models/progress.model';

@Injectable({ providedIn: 'root' })
export class ProgressService {
  private readonly apiUrl = `${environment.apiUrl}/progress`;

  constructor(private http: HttpClient) {}

  markStatus(request: ProgressRequest): Observable<ProgressEntry> {
    return this.http.post<ProgressEntry>(this.apiUrl, request);
  }

  getMyProgress(): Observable<ProgressEntry[]> {
    return this.http.get<ProgressEntry[]>(`${this.apiUrl}/me`);
  }

  getSummary(): Observable<ProgressSummary> {
    return this.http.get<ProgressSummary>(`${this.apiUrl}/me/summary`);
  }

  remove(questionId: number): Observable<void> {
    return this.http.delete<void>(`${this.apiUrl}/${questionId}`);
  }
}
