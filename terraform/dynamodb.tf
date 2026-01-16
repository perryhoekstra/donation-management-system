resource "aws_dynamodb_table" "donations" {
  name           = "${var.project_name}-donations-${var.environment}"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "id"

  attribute {
    name = "id"
    type = "S"
  }

  attribute {
    name = "donorName"
    type = "S"
  }

  attribute {
    name = "date"
    type = "S"
  }

  global_secondary_index {
    name            = "DonorIndex"
    hash_key        = "donorName"
    range_key       = "date"
    projection_type = "ALL"
  }

  tags = {
    Name        = "${var.project_name}-donations"
    Environment = var.environment
  }
}

resource "aws_dynamodb_table" "distributions" {
  name           = "${var.project_name}-distributions-${var.environment}"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "id"

  attribute {
    name = "id"
    type = "S"
  }

  attribute {
    name = "date"
    type = "S"
  }

  global_secondary_index {
    name            = "DateIndex"
    hash_key        = "date"
    projection_type = "ALL"
  }

  tags = {
    Name        = "${var.project_name}-distributions"
    Environment = var.environment
  }
}