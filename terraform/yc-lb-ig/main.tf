provider "yandex" {
  token     = var.yc_token
  cloud_id  = var.yc_cloud_id
  folder_id = var.yc_folder_id
  zone      = var.yc_zone
}

resource "yandex_vpc_network" "ig" {
  name = "ig-network"
}

resource "yandex_vpc_subnet" "ig_a" {
  name           = "ig-subnet-a"
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.ig.id
  v4_cidr_blocks = ["10.20.0.0/24"]
}

resource "yandex_vpc_subnet" "ig_e" {
  name           = "ig-subnet-e"
  zone           = "ru-central1-e"
  network_id     = yandex_vpc_network.ig.id
  v4_cidr_blocks = ["10.21.0.0/24"]
}

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

resource "yandex_iam_service_account" "ig" {
  name = "ig-sa"
}

resource "yandex_resourcemanager_folder_iam_member" "ig_editor" {
  folder_id = var.yc_folder_id
  role      = "editor"
  member    = "serviceAccount:${yandex_iam_service_account.ig.id}"
}

resource "yandex_compute_instance_group" "web" {
  name               = "web-instance-group"
  folder_id          = var.yc_folder_id
  service_account_id = yandex_iam_service_account.ig.id
  depends_on         = [yandex_resourcemanager_folder_iam_member.ig_editor]

  instance_template {
    platform_id = "standard-v3"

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
      subnet_ids = [yandex_vpc_subnet.ig_a.id, yandex_vpc_subnet.ig_e.id]
      nat        = true
    }

    metadata = {
      ssh-keys  = "ubuntu:${file(var.ssh_public_key_path)}"
      user-data = file("${path.module}/cloud-init.yaml")
    }
  }

  scale_policy {
    fixed_scale {
      size = 2
    }
  }

  deploy_policy {
    max_unavailable = 1
    max_expansion   = 0
  }

  allocation_policy {
    zones = ["ru-central1-a", "ru-central1-e"]
  }

  load_balancer {
    target_group_name = "web-ig-target-group"
  }
}

resource "yandex_lb_network_load_balancer" "ig" {
  name = "web-ig-load-balancer"

  listener {
    name        = "http-listener"
    port        = 80
    target_port = 80
    external_address_spec {
      ip_version = "ipv4"
    }
  }

  attached_target_group {
    target_group_id = yandex_compute_instance_group.web.load_balancer[0].target_group_id

    healthcheck {
      name = "http-check"
      http_options {
        port = 80
        path = "/"
      }
    }
  }
}

output "lb_external_ip_ig" {
  description = "Внешний IP балансировщика группы ВМ"
  value       = [for l in yandex_lb_network_load_balancer.ig.listener : one(l.external_address_spec).address]
}
