# определяем id, имя ВМ, целевой сервер и ресурсы ВМ
resource "proxmox_vm_qemu" "gitlab" {
  vmid        = 180
  name        = "gitlab1"
  target_node = "promax"

  agent            = 1
  cores            = 2
  memory           = 8192
  boot             = "order=scsi0"
  clone            = "web-server-01" # выбираем, с какого темплейта клонируем
  full_clone       = true
  scsihw           = "virtio-scsi-single"
  vm_state         = "running"
  automatic_reboot = true

  # cloud-init
  cicustom   = "vendor=local:snippets/qemu-guest-agent.yml"
  ciupgrade  = true
  nameserver = ""
  ipconfig0  = "ip=192.168.0.180/24,gw=192.168.0.1"
  skip_ipv6  = true
  ciuser     = "alex"
  sshkeys    = var.ssh_key

  # защита от удаления
  #lifecycle {
  #  prevent_destroy = true
  #}

  # serial port
  serial {
    id = 0
  }

  # диски
  disks {
    scsi {
      scsi0 {
        disk {
          storage = "local-lvm"
          size    = "32G"
        }
      }
    }

    ide {
      ide2 {
        cloudinit {
          storage = "local-lvm"
        }
      }
    }
  }

  # сеть
  network {
    id     = 0
    bridge = "vmbr0"
    model  = "virtio"
  }
}