output "public_ips_example1" {
  description = "Public IPs of instances created in region_value1"
  value       = aws_instance.example1[*].public_ip
}

output "public_ips_example2" {
  description = "Public IPs of instances created in region_value2"
  value       = aws_instance.example2[*].public_ip
}

output "regions_used" {
  description = "Regions that were used for deployment"
  value = [
    var.region_value1,
    var.region_value2
  ]
}
