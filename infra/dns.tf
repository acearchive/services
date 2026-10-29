locals {
  # Cloudflare interprets this TTL to mean "automatic".
  auto_ttl = 1
}

resource "cloudflare_dns_record" "omeka_a" {
  zone_id = data.cloudflare_zone.acearchive.id
  name    = "omeka"
  type    = "A"
  content = var.vps_ipv4
  ttl     = local.auto_ttl
  proxied = false
}

resource "cloudflare_dns_record" "omeka_aaaa" {
  zone_id = data.cloudflare_zone.acearchive.id
  name    = "omeka"
  type    = "AAAA"
  content = var.vps_ipv6
  ttl     = local.auto_ttl
  proxied = false
}

resource "cloudflare_dns_record" "connector_a" {
  zone_id = data.cloudflare_zone.acearchive.id
  name    = "connector"
  type    = "A"
  content = var.vps_ipv4
  ttl     = local.auto_ttl
  proxied = false
}

resource "cloudflare_dns_record" "connector_aaaa" {
  zone_id = data.cloudflare_zone.acearchive.id
  name    = "connector"
  type    = "AAAA"
  content = var.vps_ipv6
  ttl     = local.auto_ttl
  proxied = false
}

resource "cloudflare_dns_record" "umami_a" {
  zone_id = data.cloudflare_zone.acearchive.id
  name    = "umami"
  type    = "A"
  content = var.vps_ipv4
  ttl     = local.auto_ttl
  proxied = false
}

resource "cloudflare_dns_record" "umami_aaaa" {
  zone_id = data.cloudflare_zone.acearchive.id
  name    = "umami"
  type    = "AAAA"
  content = var.vps_ipv6
  ttl     = local.auto_ttl
  proxied = false
}

resource "cloudflare_dns_record" "apex_mx" {
  for_each = {
    route1 = {
      value    = "eu1-smtp.messagingengine.com"
      priority = 10
    }
    route2 = {
      value    = "eu2-smtp.messagingengine.com"
      priority = 20
    }
  }

  zone_id  = data.cloudflare_zone.acearchive.id
  name     = "@"
  type     = "MX"
  content  = each.value.value
  priority = each.value.priority
  ttl      = local.auto_ttl
  proxied  = false
}

resource "cloudflare_dns_record" "apex_txt_spf" {
  zone_id = data.cloudflare_zone.acearchive.id
  name    = "@"
  type    = "TXT"
  content = "v=spf1 include:spf.messagingengine.com ?all"
  ttl     = local.auto_ttl
  proxied = false
}

resource "cloudflare_dns_record" "apex_cname_dkim" {
  for_each = {
    record1 = {
      name  = "fm1._domainkey"
      value = "fm1.acearchive.lgbt.dkim.fmhosted.com"
    }

    record2 = {
      name  = "fm2._domainkey"
      value = "fm2.acearchive.lgbt.dkim.fmhosted.com"
    }

    record3 = {
      name  = "fm3._domainkey"
      value = "fm3.acearchive.lgbt.dkim.fmhosted.com"
    }
  }

  zone_id = data.cloudflare_zone.acearchive.id
  name    = each.value.name
  type    = "CNAME"
  content = each.value.value
  ttl     = local.auto_ttl
  proxied = false
}

resource "cloudflare_dns_record" "apex_txt_dmarc" {
  zone_id = data.cloudflare_zone.acearchive.id
  name    = "_dmarc"
  type    = "TXT"
  content = "v=DMARC1; p=quarantine; pct=100; adkim=s; aspf=s"
  ttl     = local.auto_ttl
  proxied = false
}
