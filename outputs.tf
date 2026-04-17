output "flask_url" {
  value = "http://localhost:${var.flask_port}"
}

output "mongo_express_url" {
  value = "http://localhost:${var.mongo_express_port}"
}

output "mongo_volume_name" {
  value = docker_volume.mongo_data.name
}