resource "aws_apigatewayv2_api" "main" {
  name          = "${var.project_name}-api-${var.environment}"
  protocol_type = "HTTP"

  cors_configuration {
    allow_origins = ["*"]
    allow_methods = ["GET", "POST", "PUT", "DELETE", "OPTIONS"]
    allow_headers = ["*"]
  }
}

resource "aws_apigatewayv2_stage" "main" {
  api_id      = aws_apigatewayv2_api.main.id
  name        = var.environment
  auto_deploy = true
}

# Donations endpoints
resource "aws_apigatewayv2_integration" "create_donation" {
  api_id           = aws_apigatewayv2_api.main.id
  integration_type = "AWS_PROXY"
  integration_uri  = aws_lambda_function.create_donation.invoke_arn
}

resource "aws_apigatewayv2_route" "create_donation" {
  api_id    = aws_apigatewayv2_api.main.id
  route_key = "POST /donations"
  target    = "integrations/${aws_apigatewayv2_integration.create_donation.id}"
}

resource "aws_lambda_permission" "create_donation" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.create_donation.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.main.execution_arn}/*/*"
}

resource "aws_apigatewayv2_integration" "list_donations" {
  api_id           = aws_apigatewayv2_api.main.id
  integration_type = "AWS_PROXY"
  integration_uri  = aws_lambda_function.list_donations.invoke_arn
}

resource "aws_apigatewayv2_route" "list_donations" {
  api_id    = aws_apigatewayv2_api.main.id
  route_key = "GET /donations"
  target    = "integrations/${aws_apigatewayv2_integration.list_donations.id}"
}

resource "aws_lambda_permission" "list_donations" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.list_donations.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.main.execution_arn}/*/*"
}

# Distribution endpoints
resource "aws_apigatewayv2_integration" "create_distribution" {
  api_id           = aws_apigatewayv2_api.main.id
  integration_type = "AWS_PROXY"
  integration_uri  = aws_lambda_function.create_distribution.invoke_arn
}

resource "aws_apigatewayv2_route" "create_distribution" {
  api_id    = aws_apigatewayv2_api.main.id
  route_key = "POST /distributions"
  target    = "integrations/${aws_apigatewayv2_integration.create_distribution.id}"
}

resource "aws_lambda_permission" "create_distribution" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.create_distribution.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.main.execution_arn}/*/*"
}

# Report endpoints
resource "aws_apigatewayv2_integration" "inventory_report" {
  api_id           = aws_apigatewayv2_api.main.id
  integration_type = "AWS_PROXY"
  integration_uri  = aws_lambda_function.inventory_report.invoke_arn
}

resource "aws_apigatewayv2_route" "inventory_report" {
  api_id    = aws_apigatewayv2_api.main.id
  route_key = "GET /reports/inventory"
  target    = "integrations/${aws_apigatewayv2_integration.inventory_report.id}"
}

resource "aws_lambda_permission" "inventory_report" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.inventory_report.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.main.execution_arn}/*/*"
}

resource "aws_apigatewayv2_integration" "donors_report" {
  api_id           = aws_apigatewayv2_api.main.id
  integration_type = "AWS_PROXY"
  integration_uri  = aws_lambda_function.donors_report.invoke_arn
}

resource "aws_apigatewayv2_route" "donors_report" {
  api_id    = aws_apigatewayv2_api.main.id
  route_key = "GET /reports/donors"
  target    = "integrations/${aws_apigatewayv2_integration.donors_report.id}"
}

resource "aws_lambda_permission" "donors_report" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.donors_report.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.main.execution_arn}/*/*"
}