output "data_bucket_name" {
  value = aws_s3_bucket.data.bucket
}

output "assets_table_name" {
  value = aws_dynamodb_table.assets.name
}
output "queue_url" {
  value = aws_sqs_queue.main.url
}

output "dlq_url" {
  value = aws_sqs_queue.dlq.url
}