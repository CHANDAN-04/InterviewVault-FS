import { inject } from '@angular/core';
import { CanActivateFn, Router } from '@angular/router';
import { AuthService } from '../services/auth.service';
import { ToastService } from '../services/toast.service';

export const adminGuard: CanActivateFn = () => {
  const auth = inject(AuthService);
  const router = inject(Router);
  const toast = inject(ToastService);

  if (auth.currentUser()?.role === 'ADMIN') {
    return true;
  }

  toast.show('That page is only available to admins.', 'error');
  router.navigate(['/dashboard']);
  return false;
};
