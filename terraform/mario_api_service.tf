# mario service of cluster ip

resource "kubernetes_service" "mario_service" {
  metadata {
    name = "mario-service"
  }

  spec {
    selector = {
      app = "mario"
    }

    port {
      port        = 80
      target_port = 80
    }

    type = "ClusterIP"
  }
}



# api clusterIp service


resource "kubernetes_service" "api_service" {
  metadata {
    name = "api-service"
  }

  spec {
    selector = {
      app = "api"
    }

    port {
      port        = 80
      target_port = 80
    }
    type = "ClusterIP"
  }
}

