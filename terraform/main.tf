## statefullset resource

resource "kubernetes_stateful_set" "mario" {
  metadata {
    name = "mario-stateful"

  }

  spec {

    service_name = "mario-headless"
    replicas     = var.mario_replicas

    selector {
      match_labels = {

        app = "mario"

      }

    }

    template {
      metadata {
        labels = {
          app = "mario"

        }

      }

      spec {

        container {

          name = "mario"

          image = "var.mario_image"
          port {

            container_port = var.mario_container_port
          }

          volume_mount {
            name       = "mario-data"
            mount_path = "/data"


          }

        }

      }


    }



    volume_claim_template {
      metadata {
        name = "mario-data"

      }

      spec {
        access_modes = ["ReadWriteOnce"]

        resources {

          requests = {

            storage = "var.mario_storage_size"
          }


        }


      }



    }

  }


}

