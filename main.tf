provider "helm" {
  kubernetes {
    config_path = "~/.kube/config"
  }
}

resource "helm_release" "ingress-nginx" {
    name = "dev-internal-ingress-nginx"
    repository = "https://kubernetes.github.io/ingress-nginx"
    chart = "ingress-nginx"
    namespace = "ingress-private-nginx"
    create_namespace = true
    version = "4.12.0"

    values = [
        "${file("values.yaml")}"
    ]
}