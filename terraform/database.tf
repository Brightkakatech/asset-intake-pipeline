resource "aws_dynamodb_table" "assets" {
  name         = "${local.prefix}-assets"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "serial_number"

  attribute {
    name = "serial_number"
    type = "S"
  }

  point_in_time_recovery {
    enabled = true
  }
}