output "data_bucket_name" {
  value = aws_s3_bucket.data.bucket
}

output "assets_table_name" {
  value = aws_dynamodb_table.assets.name
}