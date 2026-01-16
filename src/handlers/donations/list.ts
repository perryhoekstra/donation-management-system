import { APIGatewayProxyEvent, APIGatewayProxyResult } from "aws-lambda";
import { scanTable } from "../../services/dynamodb";
import { successResponse, errorResponse } from "../../utils/response";

export const handler = async (
  event: APIGatewayProxyEvent,
): Promise<APIGatewayProxyResult> => {
  try {
    const result = await scanTable(process.env.DONATIONS_TABLE!);
    return successResponse({ donations: result.Items || [] });
  } catch (error) {
    console.error("Error listing donations:", error);
    return errorResponse("Internal server error", 500);
  }
};
