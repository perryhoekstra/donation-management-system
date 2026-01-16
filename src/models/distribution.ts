export interface Distribution {
  id: string;
  donationType: "money" | "food" | "clothing" | "other";
  amount: number;
  quantity?: number;
  date: string;
  createdAt: string;
}
