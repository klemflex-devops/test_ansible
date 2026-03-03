module "yc_instances_node" {
  source = "git::git@praktikum.gitlab.yandexcloud.net:askeladq/yc_module_vm.git"
  vm_configure = {
    "vm-master" = {
        name = "s3205831-ansible-master"
        node_count = 1
        size_boot_disk = 40
        resources = {
            cores = 4
            memory = 4
        }
    }
    "vm-worker" = {
      name = "s3205831-ansible-worker"
        node_count = 2
        size_boot_disk = 40
        resources = {
            cores = 2
            memory = 4
        }
    }
  }  
  ssh_key = "~/.ssh/pub_key_for_ansible"
}
