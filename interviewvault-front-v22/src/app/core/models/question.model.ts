export type Difficulty = 'EASY' | 'MEDIUM' | 'HARD';
export type QuestionStatus = 'PENDING' | 'APPROVED' | 'REJECTED';

export interface QuestionSummary {
  questionId: number;
  title: string;
  topicName: string;
  difficulty: Difficulty;
  status: QuestionStatus;
  externalLink: string | null;
}

export interface QuestionDetail {
  questionId: number;
  title: string;
  topicId: number;
  topicName: string;
  difficulty: Difficulty;
  description: string;
  inputFormat: string | null;
  outputFormat: string | null;
  constraints: string | null;
  solutionText: string;
  externalLink: string | null;
  status: QuestionStatus;
  companies: string[];
  submittedByName: string | null;
  approvedByName: string | null;
  createdAt: string;
  updatedAt: string;
}

export interface QuestionRequest {
  title: string;
  companyId?: number;
  topicId: number;
  difficulty: Difficulty;
  description: string;
  inputFormat?: string;
  outputFormat?: string;
  constraints?: string;
  solutionText: string;
  externalLink?: string;
}

/** Questions for a company, pre-grouped by topic then difficulty - built client-side. */
export interface TopicGroup {
  topicName: string;
  easy: QuestionSummary[];
  medium: QuestionSummary[];
  hard: QuestionSummary[];
  all: QuestionSummary[];
  total: number;
}
