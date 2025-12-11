output "public_ip" {
  value       = aws_instance.web.public_ip
  description = "Public IP address of the web server"
}

output "web_url" {
  value       = "http://${aws_instance.web.public_ip}"
  description = "URL to access the web server"
}
