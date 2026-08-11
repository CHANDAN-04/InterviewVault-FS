import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'memory',
  standalone: true
})
export class MemoryPipe implements PipeTransform {

  transform(value: unknown, ...args: unknown[]): unknown {
    return null;
  }

}
