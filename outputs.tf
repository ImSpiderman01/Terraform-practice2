output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

output "chosen_db_backend" {
  description = "Which DB option this stack is set to use later"
  value       = var.db_backend
}