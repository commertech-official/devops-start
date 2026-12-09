provider "yandex" {
  token     = var.yc_token
  cloud_id  = var.yc_cloud_id
  folder_id = var.yc_folder_id
  zone      = var.yc_zone
}

resource "yandex_vpc_network" "hw" {
  name = "hw-network"
}

resource "yandex_vpc_subnet" "hw" {
  name           = "hw-subnet"
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.hw.id
  v4_cidr_blocks = ["10.10.0.0/24"]
}

resource "yandex_vpc_subnet" "hw_b" {
  name           = "hw-subnet-k"
  zone           = "ru-central1-e"
  network_id     = yandex_vpc_network.hw.id
  v4_cidr_blocks = ["10.11.0.0/24"]
}

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

resource "yandex_compute_instance" "web" {
  count       = 2
  name        = "web-${count.index + 1}"
  zone        = ["ru-central1-a", "ru-central1-e"][count.index]
  platform_id = ["standard-v1", "standard-v3"][count.index]

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
    }
  }

  network_interface {
    subnet_id = [yandex_vpc_subnet.hw.id, yandex_vpc_subnet.hw_b.id][count.index]
    nat       = true
  }

  metadata = {
    ssh-keys  = "ubuntu:${file(var.ssh_public_key_path)}"
    user-data = file("${path.module}/cloud-init.yaml")
  }
}

resource "yandex_lb_target_group" "web" {
  name = "web-target-group"

  dynamic "target" {
    for_each = yandex_compute_instance.web
    content {
      subnet_id = target.value.network_interface[0].subnet_id
      address   = target.value.network_interface[0].ip_address
    }
  }
}

resource "yandex_lb_network_load_balancer" "web" {
  name = "web-load-balancer"

  listener {
    name        = "http-listener"
    port        = 80
    target_port = 80
    external_address_spec {
      ip_version = "ipv4"
    }
  }

  attached_target_group {
    target_group_id = yandex_lb_target_group.web.id

    healthcheck {
      name = "http-check"
      http_options {
        port = 80
        path = "/"
      }
    }
  }
}

output "lb_external_ip" {
  description = "Внешний IP балансировщика"
  value       = [for l in yandex_lb_network_load_balancer.web.listener : one(l.external_address_spec).address]
}