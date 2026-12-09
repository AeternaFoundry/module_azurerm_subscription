resource "azurerm_subscription" "subscriptions" {
  for_each = var.subscriptions

  subscription_name = each.value.subscription_name
  alias             = each.value.alias
  billing_scope_id  = each.value.billing_scope_id
  subscription_id   = each.value.subscription_id
  tags              = each.value.tags
  workload          = each.value.workload

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

