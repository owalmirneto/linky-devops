resource "local_file" "kamal_production" {
  filename = "${path.module}/config/deploy.production.yml"

  content = templatefile(
    "${path.module}/templates/deploy.production.yml.tftpl",
    {
      proxy_hosts = [cloudflare_record.production.hostname]

      db_ip     = hcloud_server.production.ipv4_address
      web_ip    = hcloud_server.production.ipv4_address
      worker_ip = hcloud_server.production.ipv4_address
    }
  )
}
