output "internal_ip" {
    description = "internal ip of VMs"
    value = module.yc_instances_node.internal_IP
}
output "external_ip" {
    description = "external ip"
    value = module.yc_instances_node.external_IP
}

output "ansible_inventory" {
  value = <<EOT
        [grafana]
        ${join("\n", [
        for name, ip in module.yc_instances_node.external_IP :
        "${name} ansible_host=${ip}" if can(regex("^grafana", name))
        ])}

        [influxdb]
        ${join("\n", [
        for name, ip in module.yc_instances_node.external_IP :
        "${name} ansible_host=${ip}" if can(regex("^influxdb", name))
        ])}

        [workers]
        ${join("\n", [
        for name, ip in module.yc_instances_node.external_IP :
        "${name} ansible_host=${ip}" if can(regex("^worker", name))
        ])}
        EOT
}