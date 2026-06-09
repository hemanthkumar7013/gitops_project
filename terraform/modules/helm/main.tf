# ── Namespaces ────────────────────────────────────────────────────────────────

resource "kubernetes_namespace" "argocd" {
  metadata { name = "argocd" }
}

resource "kubernetes_namespace" "monitoring" {
  metadata { name = "monitoring" }
}

resource "kubernetes_namespace" "logging" {
  metadata { name = "logging" }
}

# ── Gateway API CRDs ──────────────────────────────────────────────────────────
# FIX 6: Install Gateway API CRDs via kubectl apply using null_resource
# The gateway-api helm chart does not exist in standard repos
# Standard approach: apply CRDs directly from official release

resource "null_resource" "gateway_api_crds" {
  provisioner "local-exec" {
    command = <<-EOT
      kubectl apply -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.1.0/standard-install.yaml \
        --server=https://${var.cluster_endpoint} \
        --token=${var.cluster_token} \
        --certificate-authority=<(echo "${var.cluster_ca}" | base64 -d)
    EOT
    interpreter = ["bash", "-c"]
  }
}

# ── AWS Load Balancer Controller ──────────────────────────────────────────────

resource "helm_release" "aws_lbc" {
  name       = "aws-load-balancer-controller"
  repository = "https://aws.github.io/eks-charts"
  chart      = "aws-load-balancer-controller"
  version    = "1.8.1"
  namespace  = "kube-system"

  set {
    name  = "clusterName"
    value = var.cluster_name
  }
  set {
    name  = "serviceAccount.create"
    value = "true"
  }
  set {
    name  = "serviceAccount.name"
    value = "aws-load-balancer-controller"
  }
  set {
    name  = "serviceAccount.annotations.eks\\.amazonaws\\.com/role-arn"
    value = var.lbc_role_arn
  }
  set {
    name  = "enableGatewayAPI"
    value = "true"
  }

  depends_on = [null_resource.gateway_api_crds]
}

# ── ExternalDNS ───────────────────────────────────────────────────────────────

resource "helm_release" "external_dns" {
  name       = "external-dns"
  repository = "https://kubernetes-sigs.github.io/external-dns"
  chart      = "external-dns"
  version    = "1.14.5"
  namespace  = "kube-system"

  set {
    name  = "serviceAccount.create"
    value = "true"
  }
  set {
    name  = "serviceAccount.name"
    value = "external-dns"
  }
  set {
    name  = "serviceAccount.annotations.eks\\.amazonaws\\.com/role-arn"
    value = var.external_dns_role_arn
  }
  set {
    name  = "provider"
    value = "aws"
  }
  set {
    name  = "domainFilters[0]"
    value = var.domain_name
  }
  set {
    name  = "policy"
    value = "sync"
  }

  depends_on = [helm_release.aws_lbc]
}

# ── ArgoCD ────────────────────────────────────────────────────────────────────

resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = "6.7.18"
  namespace        = "argocd"
  create_namespace = false
  timeout          = 300

  set {
    name  = "server.serviceAccount.annotations.eks\\.amazonaws\\.com/role-arn"
    value = var.argocd_role_arn
  }
  set {
    name  = "server.ingress.enabled"
    value = "true"
  }
  set {
    name  = "server.ingress.ingressClassName"
    value = "alb"
  }
  set {
    name  = "server.ingress.hostname"
    value = "argocd.${var.domain_name}"
  }
  set {
    name  = "server.ingress.annotations.alb\\.ingress\\.kubernetes\\.io/scheme"
    value = "internet-facing"
  }
  set {
    name  = "server.ingress.annotations.alb\\.ingress\\.kubernetes\\.io/target-type"
    value = "ip"
  }
  set {
    name  = "server.ingress.annotations.alb\\.ingress\\.kubernetes\\.io/certificate-arn"
    value = var.certificate_arn
  }
  set {
    name  = "configs.params.server\\.insecure"
    value = "true"
  }

  depends_on = [
    kubernetes_namespace.argocd,
    helm_release.aws_lbc
  ]
}

# ── ArgoCD Image Updater ──────────────────────────────────────────────────────

resource "helm_release" "argocd_image_updater" {
  name       = "argocd-image-updater"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argocd-image-updater"
  version    = "0.9.6"
  namespace  = "argocd"

  depends_on = [helm_release.argocd]
}

# ── Prometheus + Grafana + Alertmanager ───────────────────────────────────────

resource "helm_release" "kube_prometheus_stack" {
  name             = "prometheus"
  repository       = "https://prometheus-community.github.io/helm-charts"
  chart            = "kube-prometheus-stack"
  version          = "58.5.3"
  namespace        = "monitoring"
  create_namespace = false
  timeout          = 600

  values = [
    templatefile("${path.module}/values/prometheus-values.yaml", {
      prometheus_role_arn = var.prometheus_role_arn
      domain_name         = var.domain_name
      certificate_arn     = var.certificate_arn
      slack_webhook_url   = var.slack_webhook_url
    })
  ]

  depends_on = [
    kubernetes_namespace.monitoring,
    helm_release.aws_lbc
  ]
}

# ── ECK Operator ─────────────────────────────────────────────────────────────

resource "helm_release" "eck_operator" {
  name             = "eck-operator"
  repository       = "https://helm.elastic.co"
  chart            = "eck-operator"
  version          = "2.12.1"
  namespace        = "logging"
  create_namespace = false
  timeout          = 300

  depends_on = [kubernetes_namespace.logging]
}
