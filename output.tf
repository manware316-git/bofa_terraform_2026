# output "data" {
# value = data.aws_s3_bucket.s3clone.hosted_zone_id
# }

# output "data1" {
# value = {
#     bucket_name = data.aws_s3_bucket.s3clone.id
#     bucket_zone = data.aws_s3_bucket.s3clone.hosted_zone_id
# }
# }
output "var1" {
    value = var.vpc_info

}