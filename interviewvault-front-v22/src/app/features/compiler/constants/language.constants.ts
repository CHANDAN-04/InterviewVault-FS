import { LanguageConfig, ProgrammingLanguage } from '../models/compiler.model';

export const LANGUAGE_CONFIGS: Record<ProgrammingLanguage, LanguageConfig> = {
  java: {
    id: 'java',
    name: 'Java',
    extension: '.java',
    version: 'OpenJDK 25',
    placeholder: `public class Main {

    public static void main(String[] args) {

    }

}`,
  },

  python: {
    id: 'python',
    name: 'Python',
    extension: '.py',
    version: 'Python 3.14',
    placeholder: `a=int(input())
b=int(input())

print(a+b)`,
  },

  cpp: {
    id: 'cpp',
    name: 'C++',
    extension: '.cpp',
    version: 'GCC 15',
    placeholder: `#include <iostream>

using namespace std;

int main() {

    return 0;

}`,
  },

  c: {
    id: 'c',
    name: 'C',
    extension: '.c',
    version: 'GCC 15',
    placeholder: `#include <stdio.h>

int main() {

    return 0;

}`,
  },
};

export const DEFAULT_LANGUAGE: ProgrammingLanguage = 'java';

export const SUPPORTED_LANGUAGES: ProgrammingLanguage[] = [
  'java',
  'python',
  'cpp',
  'c',
];
