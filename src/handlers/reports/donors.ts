import { APIGatewayProxyEvent, APIGatewayProxyResult } from "aws-lambda";
import { scanTable } from "../../services/dynamodb";
import { successResponse, errorResponse } from "../../utils/response";
import { Donation } from "../../models/donation";

export const handler = async (
  event: APIGatewayProxyEvent,
): Promise<APIGatewayProxyResult> => {
  try {
    const result = await scanTable(process.env.DONATIONS_TABLE!);
    const donations = (result.Items || []) as Donation[];

    // Group by donor
    const donorReport: Record<
      string,
      { totalAmount: number; donationCount: number; donations: any[] }
    > = {};

    donations.forEach((donation) => {
      if (!donorReport[donation.donorName]) {
        donorReport[donation.donorName] = {
          totalAmount: 0,
          donationCount: 0,
          donations: [],
        };
      }
      donorReport[donation.donorName].totalAmount += donation.amount;
      donorReport[donation.donorName].donationCount += 1;
      donorReport[donation.donorName].donations.push({
        type: donation.donationType,
        amount: donation.amount,
        date: donation.date,
      });
    });

    return successResponse({ donorReport });
  } catch (error) {
    console.error("Error generating donor report:", error);
    return errorResponse("Internal server error", 500);
  }
};
