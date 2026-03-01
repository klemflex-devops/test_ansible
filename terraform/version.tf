terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      # Можно указать версию провайдера, с которой будет работать конфигурация.
      version = ">= 0.87.0"
    }
  }
  # Также можно указать версию CLI Terraform.
  required_version = ">= 1.3.0"

  backend "s3" {
    endpoint = "https://storage.yandexcloud.net"
    bucket = "s3205831-terraform" 
    key    = "state/ansible/terraform.tfstate"
    region = "ru-central-1"
    
    skip_region_validation      = true
    skip_credentials_validation = true
  }
}

provider "yandex" {
  zone      = "ru-central1-a"
}