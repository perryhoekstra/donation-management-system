import { APIGatewayProxyEvent, APIGatewayProxyResult } from "aws-lambda";
import { v4 as uuidv4 } from "uuid";
import { Donation } from "../../models/donation";
import { putItem } from "../../services/dynamodb";
import { successResponse, errorResponse } from "../../utils/response";

export const handler = async (
  event: APIGatewayProxyEvent,
): Promise<APIGatewayProxyResult> => {
  try {
    if (!event.body) {
      return errorResponse("Request body is required", 400);
    }

    const body = JSON.parse(event.body);
    const { donorName, donationType, amount, quantity, date } = body;

    if (!donorName || !donationType || !amount || !date) {
      return errorResponse("Missing required fields", 400);
    }

    const donation: Donation = {
      id: uuidv4(),
      donorName,
      donationType,
      amount,
      quantity,
      date,
      createdAt: new Date().toISOString(),
    };

    await putItem(process.env.DONATIONS_TABLE!, donation);

    return successResponse({ message: "Donation created", donation }, 201);
  } catch (error) {
    console.error("Error creating donation:", error);
    return errorResponse("Internal server error", 500);
  }
};
