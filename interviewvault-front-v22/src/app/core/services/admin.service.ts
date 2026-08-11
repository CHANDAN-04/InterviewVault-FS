import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { environment } from '../../../environments/environment';
import { Company, CompanyRequest } from '../models/company.model';
import { Topic, TopicRequest } from '../models/topic.model';
import { QuestionDetail, QuestionRequest } from '../models/question.model';

@Injectable({ providedIn: 'root' })
export class AdminService {
  private readonly apiUrl = `${environment.apiUrl}/admin`;

  constructor(private http: HttpClient) {}

  // ---------- Question moderation ----------

  getAllQuestions(): Observable<QuestionDetail[]> {
    return this.http.get<QuestionDetail[]>(`${this.apiUrl}/questions`);
  }

  createQuestion(request: QuestionRequest): Observable<QuestionDetail> {
    return this.http.post<QuestionDetail>(`${this.apiUrl}/questions`, request);
  }

  getPendingQuestions(): Observable<QuestionDetail[]> {
    return this.http.get<QuestionDetail[]>(`${this.apiUrl}/questions/pending`);
  }

  approveQuestion(questionId: number): Observable<QuestionDetail> {
    return this.http.put<QuestionDetail>(`${this.apiUrl}/questions/${questionId}/approve`, {});
  }

  rejectQuestion(questionId: number, reason?: string): Observable<QuestionDetail> {
    return this.http.put<QuestionDetail>(`${this.apiUrl}/questions/${questionId}/reject`, { reason });
  }

  // ---------- Question direct CRUD ----------

  updateQuestion(questionId: number, request: QuestionRequest): Observable<QuestionDetail> {
    return this.http.put<QuestionDetail>(`${this.apiUrl}/questions/${questionId}`, request);
  }

  deleteQuestion(questionId: number): Observable<void> {
    return this.http.delete<void>(`${this.apiUrl}/questions/${questionId}`);
  }

  linkCompany(questionId: number, companyId: number): Observable<QuestionDetail> {
    return this.http.post<QuestionDetail>(`${this.apiUrl}/questions/${questionId}/link-company/${companyId}`, {});
  }

  // ---------- Company CRUD ----------

  createCompany(request: CompanyRequest): Observable<Company> {
    return this.http.post<Company>(`${this.apiUrl}/companies`, request);
  }

  updateCompany(companyId: number, request: CompanyRequest): Observable<Company> {
    return this.http.put<Company>(`${this.apiUrl}/companies/${companyId}`, request);
  }

  deleteCompany(companyId: number): Observable<void> {
    return this.http.delete<void>(`${this.apiUrl}/companies/${companyId}`);
  }

  // ---------- Topic CRUD ----------

  createTopic(request: TopicRequest): Observable<Topic> {
    return this.http.post<Topic>(`${this.apiUrl}/topics`, request);
  }

  updateTopic(topicId: number, request: TopicRequest): Observable<Topic> {
    return this.http.put<Topic>(`${this.apiUrl}/topics/${topicId}`, request);
  }

  deleteTopic(topicId: number): Observable<void> {
    return this.http.delete<void>(`${this.apiUrl}/topics/${topicId}`);
  }
}
