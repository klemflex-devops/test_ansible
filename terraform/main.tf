module "yc_instances_node" {
  source = "git::git@praktikum.gitlab.yandexcloud.net:askeladq/yc_module_vm.git"
  vm_configure = {
    "vm-grafana" = {
      name = "s3205831-grafana"
        node_count = 0
        image_id = "fd8429vdm30a3688t25j"
        size_boot = 30
        resources = {
            cores = 2
            memory = 4
        }
    }
    "vm-influxdb" = {
      name = "s3205831-influxdb"
        node_count = 0
        image_id = "fd8429vdm30a3688t25j"
        size_boot = 50
        resources = {
            cores = 2
            memory = 4
        }
    }
    "vm-loki" = {
      name = "s3205831-loki"
        node_count = 0
        image_id = "fd8429vdm30a3688t25j"
        size_boot = 30
        resources = {
            cores = 2
            memory = 2
        }
    }
    "vm-worker" = {
      name = "s3205831-worker"
        node_count = 3
        image_id = "fd8429vdm30a3688t25j"
        size_boot = 30
        nat = true
        resources = {
            cores = 2
            memory = 2
        }
    }
  }
  ssh_key = "~/.ssh/pub_key_for_ansible"
}
