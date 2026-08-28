
## headless service resource

resource "kubernetes_service" "mario_headless" {
  metadata {
    name = "mario-headless"

  }

  spec {
    selector = {
      app = "mario"

    }

    port {
      port        = 80
      target_port = 80


    }

    cluster_ip = "None"


  }

}
