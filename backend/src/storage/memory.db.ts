export type User = {
  id: string;
  email: string;
  passwordHash: string;
  role: 'rider' | 'driver' | 'both';
  isVerified: boolean;
  rating: number;
};

export const db = {
  users: new Map<string, User>(),
  chats: new Map<string, { threadId: string; messages: { from: string; text: string; ts: string }[] }>(),
};
