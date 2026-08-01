terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

# Volume supaya data kekal (tak hilang bila container restart)
resource "docker_volume" "kuma_data" {
  name = "uptime-kuma-data"
}

# Image Uptime Kuma
resource "docker_image" "uptime_kuma" {
  name = "louislam/uptime-kuma:1"
}

# Container Uptime Kuma
resource "docker_container" "uptime_kuma" {
  name  = "uptime-kuma"
  image = docker_image.uptime_kuma.image_id

  ports {
    internal = 3001
    external = 3001
  }

  # Simpan data dalam volume (kekal)
  volumes {
    volume_name    = docker_volume.kuma_data.name
    container_path = "/app/data"
  }

  restart = "unless-stopped"
}
