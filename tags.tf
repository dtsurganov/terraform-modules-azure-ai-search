resource "time_static" "now" {}


locals {
  date = formatdate("YYYY-MM-DD", time_static.now.rfc3339)

  tags = merge(
    coalesce(var.tags, try(var.resource_group.tags, null)),
    { date_created = local.date }
  )
}
