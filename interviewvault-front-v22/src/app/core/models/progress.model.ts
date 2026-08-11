export type ProgressStatus = 'ATTEMPTED' | 'SOLVED' | 'BOOKMARKED';

export interface ProgressEntry {
  progressId: number;
  questionId: number;
  questionTitle: string;
  status: ProgressStatus;
  updatedAt: string;
}

export interface ProgressSummary {
  totalAttempted: number;
  totalSolved: number;
  totalBookmarked: number;
}

export interface ProgressRequest {
  questionId: number;
  status: ProgressStatus;
}
