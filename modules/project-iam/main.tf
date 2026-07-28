locals {
  non_authoritative_map = flatten([
    for role_name, members in var.project_iam : [
      for id in members : {
        role   = role_name
        member = id
      }
    ]
  ])
}

resource "google_project_iam_member" "project" {
  for_each = { for r, m in local.non_authoritative_map : r => m }
  project  = var.project_id
  role     = each.value.role
  member   = each.value.member
}