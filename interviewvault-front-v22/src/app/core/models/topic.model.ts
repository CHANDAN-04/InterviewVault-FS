export interface Topic {
  topicId: number;
  name: string;
  description: string | null;
}

export interface TopicRequest {
  name: string;
  description?: string;
}
