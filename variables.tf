variable "prefix" {
  description = "Название каталога (folder) в Yandex Cloud — префикс имён ресурсов"
  type        = string
  default     = "ipiris04"
}

variable "zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-d"
}

variable "subnet_cidr" {
  description = "Диапазон IP-адресов подсети"
  type        = string
  default     = "192.168.10.0/24"
}

# Идентификатор образа из семейства container-optimized-image зафиксирован,
# чтобы выход нового образа в семействе не менял план при повторном apply.
# Получить актуальный: yc compute image get-latest-from-family container-optimized-image --folder-id standard-images
variable "image_id" {
  description = "ID образа Container Optimized Image для загрузочного диска"
  type        = string
  default     = "REPLACE_WITH_IMAGE_ID"
}

variable "ssh_user" {
  description = "Пользователь ВМ"
  type        = string
  default     = "yc-user"
}
