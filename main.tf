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

resource "docker_image" "flask_app" {
  name         = "usf-flask-app:latest"
  keep_locally = true

  build {
    context = "${path.module}/app"
  }
}

resource "docker_network" "app_net" {
  name = "usf-app-net"
}

resource "docker_volume" "mongo_data" {
  name = "usf-mongo-data"
}

resource "docker_image" "mongo" {
  name = "mongo:latest"
}

resource "docker_container" "flask_app" {
  image = docker_image.flask_app.image_id
  name  = "${var.app_name}_container"


  # env = [
  #  "MONGO_URI=mongodb://admin:ChangeMe123@mongo_container:27017/?authSource=admin"
  # ]

  env = [
    "MONGO_URI=mongodb://${var.mongo_root_user}:${var.mongo_root_password}@mongo_container:27017/?authSource=admin"
  ]

  ports {
    internal = var.flask_port
    external = var.flask_port
  }

  networks_advanced {
    name = docker_network.app_net.name
  }

  depends_on = [docker_container.mongo]
}


resource "docker_container" "mongo" {
  image = docker_image.mongo.image_id
  name  = "mongo_container"

  env = [
    "MONGO_INITDB_ROOT_USERNAME=${var.mongo_root_user}",
    "MONGO_INITDB_ROOT_PASSWORD=${var.mongo_root_password}"
  ]

  networks_advanced {
    name = docker_network.app_net.name
  }

  volumes {
    volume_name    = docker_volume.mongo_data.name
    container_path = "/data/db"
  }
}



resource "docker_image" "mongo_express" {
  name = "mongo-express:latest"
}

resource "docker_container" "mongo_express" {
  image = docker_image.mongo_express.image_id
  name  = "mongo_express_container"

  env = [
    "ME_CONFIG_MONGODB_URL=mongodb://${var.mongo_root_user}:${var.mongo_root_password}@mongo_container:27017/?authSource=admin",
    "ME_CONFIG_BASICAUTH_USERNAME=${var.mongo_express_user}",
    "ME_CONFIG_BASICAUTH_PASSWORD=${var.mongo_express_password}"
  ]

  ports {
    internal = var.mongo_express_port
    external = var.mongo_express_port
  }

  networks_advanced {
    name = docker_network.app_net.name
  }

  depends_on = [docker_container.mongo]
}

