output "internal_ip" {
    description = "internal ip of VMs"
    value = module.yc_instances_node.internal_IP
}
output "external_ip" {
    description = "external ip"
    value = module.yc_instances_node.external_IP
}

output "ansible_inventory" {
  value = <<-EOT
        [grafana]
        ${join("\n", [
        for name, ip in module.yc_instances_node.external_IP :
        "${name} ansible_host=${ip}" if can(regex("^s3205831-grafana", name))
        ])}

        [influxdb]
        ${join("\n", [
        for name, ip in module.yc_instances_node.external_IP :
        "${name} ansible_host=${ip}" if can(regex("^s3205831-influxdb", name))
        ])}

        [workers]
        ${join("\n", [
        for name, ip in module.yc_instances_node.external_IP :
        "${name} ansible_host=${ip}" if can(regex("^s3205831-worker", name))
        ])}

        [loki]
        ${join("\n", [
        for name, ip in module.yc_instances_node.external_IP :
        "${name} ansible_host=${ip}" if can(regex("^s3205831-loki", name))
        ])}

        EOT
}
