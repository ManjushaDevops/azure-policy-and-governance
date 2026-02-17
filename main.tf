data "azurerm_subscription" "current" {}
resource "azurerm_policy_definition" "tag" {
  name         = "allowed-tag"
  policy_type  = "Custom"
  mode         = "Indexed"
  display_name = "allowed tag policy definition"

  policy_rule = <<POLICY_RULE
 {
    "if": {
      "Anyof": [
      {
        "field": "tags[var.allowed_tags[0]]",
        "exists": false
      },
      {
      "field": "tags[var.allowed_tags[1]]",
      "exists": false
      }
    ],
    "then": {
      "effect": "deny"
    }
}
}
POLICY_RULE
}
resource "azurerm_subscription_policy_assignment" "example" {
  name                 = "tag_assignment"
  policy_definition_id = azurerm_policy_definition.tag.id
  subscription_id      = data.azurerm_subscription.current.id
}