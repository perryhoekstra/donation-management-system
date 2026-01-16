import { APIGatewayProxyEvent, APIGatewayProxyResult } from "aws-lambda";
import { scanTable } from "../../services/dynamodb";
import { successResponse, errorResponse } from "../../utils/response";
import { Donation } from "../../models/donation";
import { Distribution } from "../../models/distribution";

export const handler = async (
  event: APIGatewayProxyEvent,
): Promise<APIGatewayProxyResult> => {
  try {
    const [donationsResult, distributionsResult] = await Promise.all([
      scanTable(process.env.DONATIONS_TABLE!),
      scanTable(process.env.DISTRIBUTIONS_TABLE!),
    ]);

    const donations = (donationsResult.Items || []) as Donation[];
    const distributions = (distributionsResult.Items || []) as Distribution[];

    // Group by donation type
    const inventory: Record<
      string,
      { totalDonated: number; totalDistributed: number; remaining: number }
    > = {};

    donations.forEach((donation) => {
      if (!inventory[donation.donationType]) {
        inventory[donation.donationType] = {
          totalDonated: 0,
          totalDistributed: 0,
          remaining: 0,
        };
      }
      inventory[donation.donationType].totalDonated += donation.amount;
    });

    distributions.forEach((distribution) => {
      if (!inventory[distribution.donationType]) {
        inventory[distribution.donationType] = {
          totalDonated: 0,
          totalDistributed: 0,
          remaining: 0,
        };
      }
      inventory[distribution.donationType].totalDistributed +=
        distribution.amount;
    });

    // Calculate remaining
    Object.keys(inventory).forEach((type) => {
      inventory[type].remaining =
        inventory[type].totalDonated - inventory[type].totalDistributed;
    });

    return successResponse({ inventory });
  } catch (error) {
    console.error("Error generating inventory report:", error);
    return errorResponse("Internal server error", 500);
  }
};
