data "archive_file" "lambda_zip" {
  type        = "zip"
  source_dir  = "../dist"
  output_path = "../lambda.zip"
}

resource "aws_lambda_function" "create_donation" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "${var.project_name}-create-donation-${var.environment}"
  role            = aws_iam_role.lambda_role.arn
  handler         = "handlers/donations/create.handler"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  runtime         = "nodejs18.x"
  timeout         = 30

  environment {
    variables = {
      DONATIONS_TABLE = aws_dynamodb_table.donations.name
      DISTRIBUTIONS_TABLE = aws_dynamodb_table.distributions.name
    }
  }
}

resource "aws_lambda_function" "list_donations" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "${var.project_name}-list-donations-${var.environment}"
  role            = aws_iam_role.lambda_role.arn
  handler         = "handlers/donations/list.handler"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  runtime         = "nodejs18.x"
  timeout         = 30

  environment {
    variables = {
      DONATIONS_TABLE = aws_dynamodb_table.donations.name
    }
  }
}

resource "aws_lambda_function" "create_distribution" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "${var.project_name}-create-distribution-${var.environment}"
  role            = aws_iam_role.lambda_role.arn
  handler         = "handlers/distributions/create.handler"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  runtime         = "nodejs18.x"
  timeout         = 30

  environment {
    variables = {
      DISTRIBUTIONS_TABLE = aws_dynamodb_table.distributions.name
    }
  }
}

resource "aws_lambda_function" "inventory_report" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "${var.project_name}-inventory-report-${var.environment}"
  role            = aws_iam_role.lambda_role.arn
  handler         = "handlers/reports/inventory.handler"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  runtime         = "nodejs18.x"
  timeout         = 30

  environment {
    variables = {
      DONATIONS_TABLE = aws_dynamodb_table.donations.name
      DISTRIBUTIONS_TABLE = aws_dynamodb_table.distributions.name
    }
  }
}

resource "aws_lambda_function" "donors_report" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "${var.project_name}-donors-report-${var.environment}"
  role            = aws_iam_role.lambda_role.arn
  handler         = "handlers/reports/donors.handler"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  runtime         = "nodejs18.x"
  timeout         = 30

  environment {
    variables = {
      DONATIONS_TABLE = aws_dynamodb_table.donations.name
    }
  }
}