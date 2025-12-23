#тут вписываем свой ssh ключ
variable "ssh_key" {
 description = "SSH public key"
 type = string
}

variable "pm_api_token_secret" {
  type = string
}
