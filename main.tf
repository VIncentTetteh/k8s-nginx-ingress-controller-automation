provider "helm" {
  kubernetes = {
    config_path = "~/.kube/config"
  }
}

resource "helm_release" "ingress-nginx" {
    name = "dev-ingress-nginx"
    repository = "https://kubernetes.github.io/ingress-nginx"
    chart = "ingress-nginx"
    namespace = "ingress-nginx"
    create_namespace = true
    version = "4.11.4"

    values = [
        "${file("values.yaml")}"
    ]
}


resource "helm_release" "ingress-nginx-internal" {
    name = "dev-ingress-nginx-internal"
    repository = "https://kubernetes.github.io/ingress-nginx"
    chart = "ingress-nginx"
    namespace = "ingress-nginx-internal"
    create_namespace = true
    version = "4.11.4"

    values = [
    yamlencode({
      controller = {
        service = {
          annotations = {
            "service.beta.kubernetes.io/aws-load-balancer-internal" = "true"
            "service.beta.kubernetes.io/aws-load-balancer-type"     = "nlb"
          }
        }
        ingressClassResource = {
          name = "internal"
        }
      }
    })
  ]
}
