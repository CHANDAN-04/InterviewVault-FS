import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { environment } from '../../../environments/environment';
import { Difficulty, QuestionDetail, QuestionRequest, QuestionSummary } from '../models/question.model';

@Injectable({ providedIn: 'root' })
export class QuestionService {
  private readonly apiUrl = environment.apiUrl;

  constructor(private http: HttpClient) {}

  getByCompany(companyId: number, topicId?: number, difficulty?: Difficulty): Observable<QuestionSummary[]> {
    let params: Record<string, string> = {};
    if (topicId) params['topicId'] = String(topicId);
    if (difficulty) params['difficulty'] = difficulty;
    return this.http.get<QuestionSummary[]>(`${this.apiUrl}/companies/${companyId}/questions`, { params });
  }

  getByTopic(topicId: number): Observable<QuestionSummary[]> {
    return this.http.get<QuestionSummary[]>(`${this.apiUrl}/topics/${topicId}/questions`);
  }

  getAll(): Observable<QuestionSummary[]> {
    return this.http.get<QuestionSummary[]>(`${this.apiUrl}/questions`);
  }

  search(keyword = ''): Observable<QuestionSummary[]> {
    const term = keyword.trim();
    return this.http.get<QuestionSummary[]>(`${this.apiUrl}/questions/search`, {
      params: term ? { keyword: term } : {},
    });
  }

  getById(questionId: number): Observable<QuestionDetail> {
    return this.http.get<QuestionDetail>(`${this.apiUrl}/questions/${questionId}`);
  }

  submit(request: QuestionRequest): Observable<QuestionDetail> {
    return this.http.post<QuestionDetail>(`${this.apiUrl}/questions`, request);
  }
}
