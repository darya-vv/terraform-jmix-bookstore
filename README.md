# Облачный сервер (terraform)

Конфигурация Terraform создаёт в Yandex Cloud инфраструктуру для веб-приложения
[jmix/jmix-bookstore](https://hub.docker.com/r/jmix/jmix-bookstore):

| Ресурс | Название |
|---|---|
| Облачная сеть | `ipiris04-network` |
| Подсеть (`ru-central1-d`, `192.168.10.0/24`) | `ipiris04-subnet` |
| ВМ (standard-v3, 2 vCPU 20 %, 8 ГБ, прерываемая, COI) | `ipiris04-docker-engine` |
| Загрузочный диск (network-ssd, 25 ГБ) | `ipiris04-docker-engine-boot-disk` |

На ВМ средствами Container Optimized Image (Docker Compose-спецификация в метаданных `docker-compose`)
запускаются контейнеры `postgres:15` и `jmix/jmix-bookstore` (порт 8080).

## Файлы

| Файл | Содержимое |
|---|---|
| `versions.tf` | версия Terraform (>= 1.5), провайдер `yandex-cloud/yandex` с зафиксированной версией, блок `provider` |
| `variables.tf` | префикс имён, зона, диапазон подсети, зафиксированный ID образа COI, пользователь |
| `main.tf` | сеть, подсеть, ВМ; открытый ключ читается из `~/.ssh/ipiris04-docker-engine.pub` |
| `docker-compose.yaml` | спецификация контейнеров для метаданных ВМ |
| `outputs.tf` | строка подключения по SSH и URL приложения |
| `.terraform.lock.hcl` | зафиксированные версия и хеши провайдера |
| `.gitignore` | исключает состояние, `.terraform/` и файлы с секретами |

## Предусловия

```bash
ssh-keygen -t ed25519 -f ~/.ssh/ipiris04-docker-engine -N ""
yc init     # каталог по умолчанию — ipiris04
```

Провайдер устанавливается через зеркало Yandex Cloud (`~/.terraformrc`):

```hcl
provider_installation {
  network_mirror {
    url     = "https://terraform-mirror.yandexcloud.net/"
    include = ["registry.terraform.io/*/*"]
  }
  direct {
    exclude = ["registry.terraform.io/*/*"]
  }
}
```

## Использование

```bash
export YC_TOKEN=$(yc iam create-token)
export YC_CLOUD_ID=$(yc config get cloud-id)
export YC_FOLDER_ID=$(yc config get folder-id)

terraform init
terraform apply
terraform output
terraform destroy
```

Состояние (`terraform.tfstate`) хранится локально в каталоге проекта и в репозиторий не попадает.
Приложение становится доступным через несколько минут после создания ВМ.
