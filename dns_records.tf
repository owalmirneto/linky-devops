data "cloudflare_zone" "production" {
  name = "lavenda.com.br"
}

resource "cloudflare_record" "production" {
  zone_id = data.cloudflare_zone.production.id
  name    = "linky"
  type    = "A"
  content = hcloud_server.production.ipv4_address
  ttl     = 1
  proxied = true

  lifecycle {
    prevent_destroy = true
  }
}
