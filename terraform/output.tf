output "instance_public_ip" {
  description = "Public IP address of EC2"
  value       = aws_instance.devops.public_ip
}


output "instance_private_ip" {
  description = "Private IP address of EC2"
  value       = aws_instance.devops.private_ip
}


output "application_url" {
  description = "Application URL"
  value       = "http://${aws_instance.devops.public_ip}:30080"
}


output "jenkins_url" {
  description = "Jenkins URL"
  value       = "http://${aws_instance.devops.public_ip}:8080"
}
