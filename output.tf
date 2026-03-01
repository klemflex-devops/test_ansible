output "internal_ip" {
    description = "internal ip of VMs"
    value = module.yc_instances_node.internal_IP
}
output "external_ip" {
    description = "external ip"
    value = module.yc_instances_node.external_IP
}