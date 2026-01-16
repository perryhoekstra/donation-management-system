output "api_endpoint" {
  description = "API Gateway endpoint"
  value       = aws_apigatewayv2_stage.main.invoke_url
}

output "donations_table_name" {
  description = "DynamoDB donations table name"
  value       = aws_dynamodb_table.donations.name
}

output "distributions_table_name" {
  description = "DynamoDB distributions table name"
  value       = aws_dynamodb_table.distributions.name
}