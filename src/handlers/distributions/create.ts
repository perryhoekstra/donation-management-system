import { APIGatewayProxyEvent, APIGatewayProxyResult } from "aws-lambda";
import { v4 as uuidv4 } from "uuid";
import { Distribution } from "../../models/distribution";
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
    const { donationType, amount, quantity, date } = body;

    if (!donationType || !amount || !date) {
      return errorResponse("Missing required fields", 400);
    }

    const distribution: Distribution = {
      id: uuidv4(),
      donationType,
      amount,
      quantity,
      date,
      createdAt: new Date().toISOString(),
    };

    await putItem(process.env.DISTRIBUTIONS_TABLE!, distribution);

    return successResponse(
      { message: "Distribution created", distribution },
      201,
    );
  } catch (error) {
    console.error("Error creating distribution:", error);
    return errorResponse("Internal server error", 500);
  }
};
