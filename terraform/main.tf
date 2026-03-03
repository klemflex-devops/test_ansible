module "yc_instances_node" {
  source = "git::git@praktikum.gitlab.yandexcloud.net:askeladq/yc_module_vm.git"
  vm_configure = {
    "vm-master" = {
        name = "s3205831-ansible-master"
        node_count = 1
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
    "vm-worker" = {
      name = "s3205831-ansible-worker"
        node_count = 3
        resources = {
            cores = 2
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
  }
  image_id = "fd835npr436ep5g144gq"  
  ssh_key = "~/.ssh/pub_key_for_ansible"
}
