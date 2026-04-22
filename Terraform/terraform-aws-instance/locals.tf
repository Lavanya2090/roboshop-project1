locals {
    common_tags = {
        Environment = var.environment
        project = var.project
        terraform = true
    }
    ec2_final_tags = merge (
        locals.common_tags,
        var.tags
    )
}