module "yc_instances_node" {
  source = "git::git@praktikum.gitlab.yandexcloud.net:askeladq/yc_module_vm.git"
  vm_configure = {
    "vm" = {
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
  }
  ssh_key = "~/.ssh/pub_key_for_ansible"
}
