variable "name" {
  type        = string
  description = <<-DESCRIPTION
    (Required) The Name which should be used for this resource.
    Changing this forces a new resource to be created.
  DESCRIPTION
}


variable "resource_group_name" {
  type        = string
  description = "(Required) The name of the Resource Group where the resource should exist. Changing this forces a new Search Service to be created."
  default     = null
}


variable "location" {
  type        = string
  description = "(Required) The Azure Region where the resource should exist. Changing this forces a new Search Service to be created."
  default     = null
}


variable "tags" {
  type        = map(any)
  description = "(Optional) Specifies a mapping of tags which should be assigned to this resource."
  default     = null
}


variable "resource_group" {
  type = object({
    name     = string
    location = string
    tags     = map(string)
  })
  description = <<-DESCRIPTION
    name     = (Required) The name of the Resource Group where the resource should exist. Changing this forces a new Search Service to be created.
    location = (Required) The Azure Region where the resource should exist. Changing this forces a new Search Service to be created.
    tags     = (Optional) Specifies a mapping of tags which should be assigned to this resource.
  DESCRIPTION
  default     = null
}


variable "sku" {
  type        = string
  description = <<-DESCRIPTION
     (Required) The SKU which should be used for this Search Service. Possible values include
     'basic', 'free', 'standard', 'standard2', 'standard3', 'storage_optimized_l1' and 'storage_optimized_l2'.
     NOTE:
      - The 'basic' and 'free' SKUs provision the Search Service in a Shared Cluster - the 'standard' SKUs use a Dedicated Cluster.
      - The SKUs 'standard2', 'standard3', 'storage_optimized_l1' and 'storage_optimized_l2' are only available by submitting
        a quota increase request to Microsoft. Please see the product documentation on how to submit a quota increase request. (https://learn.microsoft.com/azure/azure-resource-manager/troubleshooting/error-resource-quota?tabs=azure-cli)
      - SKU upgrades between Basic and Standard (S1, S2, S3) tiers from a lower tier to a higher tier
        (e.g., Basic → S1, S1 → S2, S2 → S3) are supported without recreating the resource. And your region must support the higher tier.
        All other SKU changes (downgrades, changes from/to Free tier, or changes to/from Storage Optimized tiers) will force creation of a new Search Service.
  DESCRIPTION
  default     = "standard"
}


variable "authentication_failure_mode" {
  type        = string
  description = <<-DESCRIPTION
    (Optional) Specifies the response that the Search Service sends for requests that fail authentication.
    Possible values include 'http401WithBearerChallenge' and 'http403'.
    NOTE:
      'authentication_failure_mode' can only be configured when using 'local_authentication_enabled' is set to 'true' - which when set together specifies that both API Keys and AzureAD Authentication should be supported.
  DESCRIPTION
  default     = "http401WithBearerChallenge"
  validation {
    condition     = contains(["http401WithBearerChallenge", "http403"], var.authentication_failure_mode)
    error_message = "The authentication_failure_mode must be either 'http401WithBearerChallenge' or 'http403'."
  }
}


variable "local_authentication_enabled" {
  type        = bool
  description = "(Optional) Specifies whether the Search Service allows authenticating using API Keys? Defaults to 'false'"
  default     = false
}


variable "partition_count" {
  type        = number
  description = <<-DESCRIPTION
    (Optional) Specifies the number of partitions which should be created.
    This field cannot be set when using a free sku (see the Microsoft documentation - https://learn.microsoft.com/azure/search/search-sku-tier).
    Possible values include 1, 2, 3, 4, 6, or 12. Defaults to 1.
    NOTE:
      when 'hosting_mode' is set to 'highDensity' the maximum number of partitions allowed is 3.
  DESCRIPTION
  default     = 1
  validation {
    condition     = contains([1, 2, 3, 4, 6, 12], var.partition_count)
    error_message = "The 'partition_count' must be one of the following values: 1, 2, 3, 4, 6, 12."
  }
}


variable "replica_count" {
  type        = number
  description = <<-DESCRIPTION
     (Optional) Specifies the number of Replica's which should be created for this Search Service.
     This field cannot be set when using a 'free' sku (see the Microsoft documentation - https://learn.microsoft.com/azure/search/search-sku-tier).
  DESCRIPTION
  default     = 1
  validation {
    condition     = var.replica_count >= 1 && var.replica_count <= 12
    error_message = "The replica_count must be between 1 and 12."
  }
}


variable "public_network_access_enabled" {
  type        = bool
  description = <<-DESCRIPTION
    (Optional) Specifies whether Public Network Access is allowed for this resource.
    Defaults to 'false'
  DESCRIPTION
  default     = false
}


variable "semantic_search_sku" {
  type        = string
  description = <<-DESCRIPTION
      (Optional) Specifies the Semantic Search SKU which should be used for this Search Service.
      Possible values include 'free' and 'standard'.
      NOTE:
        The 'semantic_search_sku' cannot be defined if your Search Services 'sku' is set to 'free'.
        The Semantic Search feature is only available in certain regions,
        please see the product documentation for more information (https://learn.microsoft.com/azure/search/semantic-search-overview#availability-and-pricing).
    DESCRIPTION
  default     = null
}
