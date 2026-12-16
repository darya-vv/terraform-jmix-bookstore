locals {
  vm_name = "${var.prefix}-docker-engine"

  # Открытый ключ читается из файла; закрытый ключ конфигурация не читает.
  ssh_public_key_path = "~/.ssh/${local.vm_name}.pub"
  ssh_public_key      = trimspace(file(pathexpand(local.ssh_public_key_path)))
}

resource "yandex_vpc_network" "network" {
  name = "${var.prefix}-network"
}

resource "yandex_vpc_subnet" "subnet" {
  name           = "${var.prefix}-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.network.id
  v4_cidr_blocks = [var.subnet_cidr]
}

resource "yandex_compute_instance" "docker_engine" {
  name        = local.vm_name
  hostname    = local.vm_name
  zone        = var.zone
  platform_id = "standard-v3" # Intel Ice Lake

  resources {
    cores         = 2
    memory        = 8
    core_fraction = 20
  }

  scheduling_policy {
    preemptible = true
  }

  boot_disk {
    initialize_params {
      name     = "${local.vm_name}-boot-disk"
      type     = "network-ssd"
      size     = 25
      image_id = var.image_id
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet.id
    nat       = true # публичный IP-адрес
  }

  metadata = {
    ssh-keys       = "${var.ssh_user}:${local.ssh_public_key}"
    docker-compose = file("${path.module}/docker-compose.yaml")
  }
}
