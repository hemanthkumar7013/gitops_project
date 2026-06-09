output "lbc_role_arn"          { value = aws_iam_role.lbc.arn }
output "external_dns_role_arn" { value = aws_iam_role.external_dns.arn }
output "argocd_role_arn"       { value = aws_iam_role.argocd.arn }
output "prometheus_role_arn"   { value = aws_iam_role.prometheus.arn }
