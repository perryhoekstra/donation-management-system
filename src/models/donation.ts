export interface Donation {
  id: string;
  donorName: string;
  donationType: "money" | "food" | "clothing" | "other";
  amount: number;
  quantity?: number;
  date: string;
  createdAt: string;
}
