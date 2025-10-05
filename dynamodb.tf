resource "aws_dynamodb_table" "fx_database" {
  name = var.fx_dynamotable_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "id"

  attribute {
    name = "id"
    type = "S"
  }

  



}