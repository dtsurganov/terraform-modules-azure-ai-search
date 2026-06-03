# tflint-ignore-file: terraform_required_providers, terraform_required_version
module "AI_Search" {
  source = "git::https://github.com/dtsurganov/terraform-modules-azure-ai-search?ref=v1.0.0"

  name                          = "resource name"
  sku                           = "standard" ## Default: "standard". Possible values: "basic", "standard", "standard2"
  partition_count               = 1          ## Default: 1. Possible values: 1, 2, 3, 4, 6, 12. NOTE: when 'hosting_mode' is set to 'highDensity' the maximum number of partitions allowed is 3.
  replica_count                 = 1          ## Default: 1. Possible values: between 1 and 12.
  public_network_access_enabled = true       ## Default: false
  semantic_search_sku           = "free"     ## Possible values: "free", "standard". Cannot be defined if 'sku' is set to 'free'

  resource_group_name = "resource group name"
  location            = "westeurope"
  tags = {
    Environment = "dev"
  }
}
