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
