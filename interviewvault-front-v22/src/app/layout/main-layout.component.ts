import { Component } from '@angular/core';
import { RouterOutlet } from '@angular/router';
import { NavbarComponent } from '../shared/components/navbar/navbar.component';

@Component({
  selector: 'app-main-layout',
  standalone: true,
  imports: [RouterOutlet, NavbarComponent],
  template: `
    <app-navbar></app-navbar>
    <main class="page-main">
      <router-outlet></router-outlet>
    </main>
  `,
  styles: [`
    .page-main {
      min-height: calc(100vh - 64px);
    }
  `],
})
export class MainLayoutComponent {}
