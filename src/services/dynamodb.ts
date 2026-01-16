import { DynamoDBClient } from "@aws-sdk/client-dynamodb";
import {
  DynamoDBDocumentClient,
  PutCommand,
  GetCommand,
  ScanCommand,
  QueryCommand,
} from "@aws-sdk/lib-dynamodb";

const client = new DynamoDBClient({});
const docClient = DynamoDBDocumentClient.from(client);

export const putItem = async (tableName: string, item: any) => {
  const command = new PutCommand({
    TableName: tableName,
    Item: item,
  });
  return await docClient.send(command);
};

export const getItem = async (tableName: string, key: any) => {
  const command = new GetCommand({
    TableName: tableName,
    Key: key,
  });
  return await docClient.send(command);
};

export const scanTable = async (tableName: string) => {
  const command = new ScanCommand({
    TableName: tableName,
  });
  return await docClient.send(command);
};

export const queryByIndex = async (
  tableName: string,
  indexName: string,
  keyCondition: any,
) => {
  const command = new QueryCommand({
    TableName: tableName,
    IndexName: indexName,
    ...keyCondition,
  });
  return await docClient.send(command);
};
