terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
    }
  }
}

provider "docker" {}

resource "null_resource" "dockervol" {
  provisioner "local-exec" {
    command = "echo ${docker_container.nodered_container.name} >> containers.txt"
  }

  provisioner "local-exec" {
    when    = destroy
    command = "rm -f containers.txt"
  }
}

resource "docker_image" "nodered_image" {
  name = "nodered/node-red"
}

resource "random_string" "random" {
  length  = 5
  special = false
}

resource "docker_container" "nodered_container" {
  name  = "nodered-${random_string.random.result}"
  image = docker_image.nodered_image.name  # ✅ FIXED HERE
  ports {
    internal = 1880
    external = 1880
  }
}