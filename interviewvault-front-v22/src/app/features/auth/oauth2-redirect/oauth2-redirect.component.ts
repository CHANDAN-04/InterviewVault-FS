import { Component, OnInit, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ActivatedRoute, Router } from '@angular/router';
import { AuthService } from '../../../core/services/auth.service';
import { ToastService } from '../../../core/services/toast.service';

@Component({
  selector: 'app-oauth2-redirect',
  standalone: true,
  imports: [CommonModule],
  template: `
    <div class="redirect-screen">
      <span class="spinner spinner-lg"></span>
      <p>Signing you in…</p>
    </div>
  `,
  styles: [`
    .redirect-screen {
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      gap: 16px;
      min-height: 100vh;
      background: var(--bg-app);
      color: var(--text-secondary);
    }
    .spinner-lg {
      width: 36px;
      height: 36px;
      border-width: 3px;
    }
  `],
})
export class Oauth2RedirectComponent implements OnInit {
  private route = inject(ActivatedRoute);
  private router = inject(Router);
  private auth = inject(AuthService);
  private toast = inject(ToastService);

  ngOnInit(): void {
    const token = this.route.snapshot.queryParamMap.get('token');

    if (!token) {
      this.router.navigate(['/login'], { queryParams: { error: 'oauth2_failed' } });
      return;
    }

    this.auth.loadProfileWithToken(token).subscribe({
      next: () => {
        this.toast.show('Welcome to InterviewVault!', 'success');
        this.router.navigate(['/dashboard']);
      },
      error: () => {
        this.router.navigate(['/login'], { queryParams: { error: 'oauth2_failed' } });
      },
    });
  }
}
