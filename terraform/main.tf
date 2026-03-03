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
    "vm-worker" = {
      name = "s3205831-ansible-worker"
        node_count = 3
        image_id = "fd835npr436ep5g144gq"
        resources = {
            cores = 2
            memory = 4
        }
    }
    "vm-worker-centos" = {
      name = "s3205831-ansible-worker-centos"
        node_count = 1
        image_id = "fd84cmtk4glnq12cso0d"
        resources = {
            cores = 2
            memory = 2
        }
    }
  }
  ssh_key = "~/.ssh/pub_key_for_ansible"
}
