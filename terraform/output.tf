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
    [servers]
    ${join("\n", [
    for name, ip in module.yc_instances_node.external_IP :
    "${name} ansible_host=${ip}"
    ])}
    EOT
}