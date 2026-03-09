module "yc_instances_node" {
  source = "git::git@praktikum.gitlab.yandexcloud.net:askeladq/yc_module_vm.git"
  vm_configure = {
    "vm-master" = {
        name = "s3205831-ansible-master"
        node_count = 1
        size_boot = 40
        image_id = "fd8429vdm30a3688t25j"  
        resources = {
            cores = 4
            memory = 4
        }
    }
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
    "vm-test" = {
      name = "s3205831-test"
        node_count = 0
        image_id = "fd8429vdm30a3688t25j"
        size_boot = 30
        resources = {
            cores = 2
            memory = 4
        }
    }
  }
  ssh_key = "~/.ssh/pub_key_for_ansible"
}
