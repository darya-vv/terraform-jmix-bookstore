terraform {
  required_version = ">= 1.5"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "0.266.0"
    }
  }
}

# Аутентификация: IAM-токен, облако и каталог берутся из переменных окружения
# YC_TOKEN, YC_CLOUD_ID и YC_FOLDER_ID.
provider "yandex" {
  zone = var.zone
}
