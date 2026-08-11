import { Routes } from '@angular/router';
import { authGuard } from './core/guards/auth.guard';
import { adminGuard } from './core/guards/admin.guard';

export const routes: Routes = [
  {
    path: 'login',
    loadComponent: () => import('./features/auth/login/login.component').then((m) => m.LoginComponent),
  },
  {
    path: 'register',
    loadComponent: () => import('./features/auth/register/register.component').then((m) => m.RegisterComponent),
  },
  {
    path: 'oauth2/redirect',
    loadComponent: () =>
      import('./features/auth/oauth2-redirect/oauth2-redirect.component').then((m) => m.Oauth2RedirectComponent),
  },
  {
    path: '',
    loadComponent: () => import('./layout/main-layout.component').then((m) => m.MainLayoutComponent),
    canActivate: [authGuard],
    children: [
      {
        path: 'dashboard',
        loadComponent: () => import('./features/dashboard/dashboard.component').then((m) => m.DashboardComponent),
      },
      {
        path: 'company/:id',
        loadComponent: () =>
          import('./features/company-questions/company-questions.component').then((m) => m.CompanyQuestionsComponent),
      },
      {
        path: 'topic/:id',
        loadComponent: () =>
          import('./features/topic-questions/topic-questions.component').then((m) => m.TopicQuestionsComponent),
      },
      {
        path: 'question/:id',
        loadComponent: () =>
          import('./features/question-detail/question-detail.component').then((m) => m.QuestionDetailComponent),
      },
      {
        path: 'submit-question',
        loadComponent: () =>
          import('./features/submit-question/submit-question.component').then((m) => m.SubmitQuestionComponent),
      },
      {
        path: 'profile',
        loadComponent: () => import('./features/profile/profile.component').then((m) => m.ProfileComponent),
      },
      {
        path: 'admin',
        canActivate: [adminGuard],
        loadComponent: () => import('./features/admin/admin.component').then((m) => m.AdminComponent),
      },
      { path: '', redirectTo: 'dashboard', pathMatch: 'full' },
    ],
  },
  { path: '**', redirectTo: 'dashboard' },
];
