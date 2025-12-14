output "cluster_name" { value = module.eks.cluster_id }
output "cluster_endpoint" { value = module.eks.cluster_endpoint }
output "cluster_kubeconfig" { value = module.eks.kubeconfig }
output "ecr_repo_url" { value = aws_ecr_repository.flask_app.repository_url }
