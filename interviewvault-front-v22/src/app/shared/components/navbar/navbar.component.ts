import { Component, ElementRef, HostListener, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router, RouterLink } from '@angular/router';
import { Subject, debounceTime, distinctUntilChanged, switchMap } from 'rxjs';
import { AuthService } from '../../../core/services/auth.service';
import { GlobalSearchService, GlobalSearchResult } from '../../../core/services/global-search.service';
import { ProgressService } from '../../../core/services/progress.service';
import { ProgressSummary } from '../../../core/models/progress.model';

@Component({
  selector: 'app-navbar',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink],
  templateUrl: './navbar.component.html',
  styleUrl: './navbar.component.scss',
})
export class NavbarComponent implements OnInit {
  auth = inject(AuthService);
  private globalSearch = inject(GlobalSearchService);
  private progressService = inject(ProgressService);
  private router = inject(Router);
  private elRef = inject(ElementRef);

  searchTerm = '';
  searchOpen = signal(false);
  profileOpen = signal(false);
  results = signal<GlobalSearchResult>({ companies: [], topics: [] });
  searching = signal(false);
  summary = signal<ProgressSummary | null>(null);

  private searchInput$ = new Subject<string>();

  ngOnInit(): void {
    this.searchInput$
      .pipe(
        debounceTime(280),
        distinctUntilChanged(),
        switchMap((term) => {
          this.searching.set(true);
          return this.globalSearch.search(term);
        })
      )
      .subscribe((res) => {
        this.results.set(res);
        this.searching.set(false);
      });

    if (this.auth.isLoggedIn()) {
      this.loadSummary();
    }
  }

  private loadSummary(): void {
    this.progressService.getSummary().subscribe({
      next: (s) => this.summary.set(s),
      error: () => this.summary.set(null),
    });
  }

  onSearchChange(term: string): void {
    this.searchTerm = term;
    this.searchOpen.set(term.trim().length > 0);
    this.searchInput$.next(term);
  }

  goToCompany(companyId: number): void {
    this.closeSearch();
    this.router.navigate(['/company', companyId]);
  }

  goToTopic(topicId: number): void {
    this.closeSearch();
    this.router.navigate(['/topic', topicId]);
  }

  goToQuestion(questionId: number): void {
    this.closeSearch();
    this.router.navigate(['/question', questionId]);
  }

  closeSearch(): void {
    this.searchOpen.set(false);
    this.searchTerm = '';
  }

  toggleProfile(): void {
    this.profileOpen.update((v) => !v);
    if (this.profileOpen()) {
      this.loadSummary();
    }
  }

  logout(): void {
    this.auth.logout();
    this.profileOpen.set(false);
    this.router.navigate(['/login']);
  }

  initials(name: string | undefined): string {
    if (!name) return '?';
    const parts = name.trim().split(/\s+/);
    const first = parts[0]?.[0] ?? '';
    const last = parts.length > 1 ? parts[parts.length - 1]?.[0] ?? '' : '';
    return (first + last).toUpperCase();
  }

  @HostListener('document:click', ['$event'])
  onDocumentClick(event: MouseEvent): void {
    if (!this.elRef.nativeElement.contains(event.target)) {
      this.searchOpen.set(false);
      this.profileOpen.set(false);
    }
  }
}
