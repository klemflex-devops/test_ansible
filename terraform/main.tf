module "yc_instances_node" {
  source = "git::git@praktikum.gitlab.yandexcloud.net:askeladq/yc_module_vm.git"
  vm_configure = {
    "vm-master" = {
        name = "s3205831-ansible-master"
        node_count = 1
        image_id = "fd835npr436ep5g144gq"  
        resources = {
            cores = 4
            memory = 4
        }
        extra_disks = {
          "backup" = {
            name = "s3205831-backup"
            size = 40
            type = "network-hdd"
            }
        }
    }
    "vm-grafana" = {
      name = "s3205831-grafana"
        node_count = 1
        image_id = "fd8429vdm30a3688t25j"
        size_boot = 30
        resources = {
            cores = 2
            memory = 4
        }
    }
    "vm-influxdb" = {
      name = "s3205831-influxdb"
        node_count = 1
        image_id = "fd8429vdm30a3688t25j"
        size_boot = 50
        resources = {
            cores = 2
            memory = 4
        }
    }
    "vm-test" = {
      name = "s3205831-test"
        node_count = 3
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
