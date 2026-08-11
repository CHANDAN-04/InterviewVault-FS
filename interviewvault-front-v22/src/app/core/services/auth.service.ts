import { Injectable, computed, signal } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, tap } from 'rxjs';
import { environment } from '../../../environments/environment';
import { AuthResponse, LoginRequest, RegisterRequest, UserProfile } from '../models/auth.model';

const TOKEN_KEY = 'iv_token';
const USER_KEY = 'iv_user';

@Injectable({ providedIn: 'root' })
export class AuthService {
  private readonly apiUrl = `${environment.apiUrl}/auth`;

  /** Signals so the navbar / profile / route guards all react instantly to login/logout. */
  private readonly currentUserSignal = signal<UserProfile | null>(this.readStoredUser());
  readonly currentUser = this.currentUserSignal.asReadonly();
  readonly isLoggedIn = computed(() => this.currentUserSignal() !== null);

  constructor(private http: HttpClient) {}

  register(request: RegisterRequest): Observable<AuthResponse> {
    return this.http
      .post<AuthResponse>(`${this.apiUrl}/register`, request)
      .pipe(tap((res) => this.persistSession(res)));
  }

  login(request: LoginRequest): Observable<AuthResponse> {
    return this.http
      .post<AuthResponse>(`${this.apiUrl}/login`, request)
      .pipe(tap((res) => this.persistSession(res)));
  }

  /** Called by the OAuth2 redirect page once it has a token but no profile yet. */
  loadProfileWithToken(token: string): Observable<UserProfile> {
    localStorage.setItem(TOKEN_KEY, token);
    return this.http.get<UserProfile>(`${this.apiUrl}/me`).pipe(
      tap((profile) => {
        localStorage.setItem(USER_KEY, JSON.stringify(profile));
        this.currentUserSignal.set(profile);
      }),
    );
  }

  loginWithGoogle(): void {
    window.location.href = `${environment.oauth2BaseUrl}/oauth2/authorization/google`;
  }

  loginWithGitHub(): void {
    window.location.href = `${environment.oauth2BaseUrl}/oauth2/authorization/github`;
  }

  logout(): void {
    localStorage.removeItem(TOKEN_KEY);
    localStorage.removeItem(USER_KEY);
    this.currentUserSignal.set(null);
  }

  getToken(): string | null {
    return localStorage.getItem(TOKEN_KEY);
  }

  private persistSession(res: AuthResponse): void {
    localStorage.setItem(TOKEN_KEY, res.token);
    const profile: UserProfile = {
      userId: res.userId,
      name: res.name,
      email: res.email,
      role: res.role,
    };
    localStorage.setItem(USER_KEY, JSON.stringify(profile));
    this.currentUserSignal.set(profile);
  }

  private readStoredUser(): UserProfile | null {
    const raw = localStorage.getItem(USER_KEY);
    if (!raw) return null;
    try {
      return JSON.parse(raw) as UserProfile;
    } catch {
      return null;
    }
  }
}
