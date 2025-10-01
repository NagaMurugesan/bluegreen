# OPTIONAL: Stop demoted instance using local aws cli - only if var.auto_demote = true
locals {
  demoted_instance_id = lower(var.active_color) == "blue" ? aws_instance.green.id : aws_instance.blue.id
}

resource "null_resource" "demote_instance" {
  count = var.auto_demote ? 1 : 0

  triggers = {
    active_color = var.active_color
    demoted_id   = local.demoted_instance_id
  }

  provisioner "local-exec" {
    command = <<EOT
      # stop the demoted instance
      aws ec2 stop-instances --instance-ids ${local.demoted_instance_id} --region ${var.aws_region}
      echo "Requested stop for demoted instance ${local.demoted_instance_id}"
    EOT
  }
}
