# mario ingress service


resource "kubernetes_ingress_v1" "mario_ingress" {
  metadata {
    name = "mario-ingress"
    annotations = {
      "nginx.ingress.kubernetes.io/use-regex"      = "true"
      "nginx.ingress.kubernetes.io/rewrite-target" = "/$2"

    }


  }

  spec {
    ingress_class_name = "nginx"

    rule {
      http {
        path {
          path      = "/mario(/|$)(.*)"
          path_type = "ImplementationSpecific"

          backend {
            service {
              name = kubernetes_service.mario_service.metadata[0].name
              port {
                number = 80
              }
            }
          }
        }

        path {
          path      = "/api(/|$)(.*)"
          path_type = "ImplementationSpecific"

          backend {
            service {
              name = kubernetes_service.api_service.metadata[0].name
              port {
                number = 80
              }
            }
          }
        }
      }
    }
  }
}


