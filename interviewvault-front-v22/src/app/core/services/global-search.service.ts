import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, of } from 'rxjs';
import { map } from 'rxjs/operators';
import { environment } from '../../../environments/environment';
import { Company } from '../models/company.model';
import { Topic } from '../models/topic.model';

export interface GlobalSearchResult {
  companies: Company[];
  topics: Topic[];
}

@Injectable({ providedIn: 'root' })
export class GlobalSearchService {
  private readonly apiUrl = `${environment.apiUrl}/search`;

  constructor(private http: HttpClient) {}

  search(keyword: string): Observable<GlobalSearchResult> {
    const term = keyword.trim();
    if (term.length < 1) {
      return of({ companies: [], topics: [] });
    }
    return this.http.get<{ companies: Company[]; topics: Topic[]; questions: any[] }>(
      this.apiUrl, { params: { keyword: term } }
    ).pipe(
      map(({ companies, topics }) => ({ companies, topics }))
    );
  }
}
