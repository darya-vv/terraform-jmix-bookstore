locals {
  public_ip = yandex_compute_instance.docker_engine.network_interface[0].nat_ip_address
}

output "ssh_connection" {
  description = "Строка для подключения к ВМ по SSH"
  value       = "ssh -i ~/.ssh/${local.vm_name} ${var.ssh_user}@${local.public_ip}"
}

output "app_url" {
  description = "URL веб-приложения"
  value       = "http://${local.public_ip}:8080"
}
