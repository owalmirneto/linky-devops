data "hcloud_ssh_key" "walmir" {
  name = "walmir@MacBook-Pro"
}

resource "hcloud_server" "production" {
  name        = "Linky-web"
  image       = "ubuntu-24.04"
  server_type = "cx23"
  location    = "nbg1"

  labels = {
    env  = "production"
    role = "web"
    app  = "linky"
  }

  ssh_keys = [data.hcloud_ssh_key.walmir.id]

  backups = true

  lifecycle {
    prevent_destroy = true
  }
}
