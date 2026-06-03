<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >=4.0.0 |
| <a name="requirement_time"></a> [time](#requirement\_time) | >=0.13.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | >=4.0.0 |
| <a name="provider_time"></a> [time](#provider\_time) | >=0.13.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_search_service.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/search_service) | resource |
| [time_static.now](https://registry.terraform.io/providers/hashicorp/time/latest/docs/resources/static) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_authentication_failure_mode"></a> [authentication\_failure\_mode](#input\_authentication\_failure\_mode) | (Optional) Specifies the response that the Search Service sends for requests that fail authentication.<br/>Possible values include 'http401WithBearerChallenge' and 'http403'.<br/>NOTE:<br/>  'authentication\_failure\_mode' can only be configured when using 'local\_authentication\_enabled' is set to 'true' - which when set together specifies that both API Keys and AzureAD Authentication should be supported. | `string` | `"http401WithBearerChallenge"` | no |
| <a name="input_local_authentication_enabled"></a> [local\_authentication\_enabled](#input\_local\_authentication\_enabled) | (Optional) Specifies whether the Search Service allows authenticating using API Keys? Defaults to 'false' | `bool` | `false` | no |
| <a name="input_location"></a> [location](#input\_location) | (Required) The Azure Region where the resource should exist. Changing this forces a new Search Service to be created. | `string` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | (Required) The Name which should be used for this resource.<br/>Changing this forces a new resource to be created. | `string` | n/a | yes |
| <a name="input_partition_count"></a> [partition\_count](#input\_partition\_count) | (Optional) Specifies the number of partitions which should be created.<br/>This field cannot be set when using a free sku (see the Microsoft documentation - https://learn.microsoft.com/azure/search/search-sku-tier).<br/>Possible values include 1, 2, 3, 4, 6, or 12. Defaults to 1.<br/>NOTE:<br/>  when 'hosting\_mode' is set to 'highDensity' the maximum number of partitions allowed is 3. | `number` | `1` | no |
| <a name="input_public_network_access_enabled"></a> [public\_network\_access\_enabled](#input\_public\_network\_access\_enabled) | (Optional) Specifies whether Public Network Access is allowed for this resource.<br/>Defaults to 'false' | `bool` | `false` | no |
| <a name="input_replica_count"></a> [replica\_count](#input\_replica\_count) | (Optional) Specifies the number of Replica's which should be created for this Search Service.<br/>This field cannot be set when using a 'free' sku (see the Microsoft documentation - https://learn.microsoft.com/azure/search/search-sku-tier). | `number` | `1` | no |
| <a name="input_resource_group"></a> [resource\_group](#input\_resource\_group) | name     = (Required) The name of the Resource Group where the resource should exist. Changing this forces a new Search Service to be created.<br/>location = (Required) The Azure Region where the resource should exist. Changing this forces a new Search Service to be created.<br/>tags     = (Optional) Specifies a mapping of tags which should be assigned to this resource. | <pre>object({<br/>    name     = string<br/>    location = string<br/>    tags     = map(string)<br/>  })</pre> | `null` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | (Required) The name of the Resource Group where the resource should exist. Changing this forces a new Search Service to be created. | `string` | `null` | no |
| <a name="input_semantic_search_sku"></a> [semantic\_search\_sku](#input\_semantic\_search\_sku) | (Optional) Specifies the Semantic Search SKU which should be used for this Search Service.<br/>Possible values include 'free' and 'standard'.<br/>NOTE:<br/>  The 'semantic\_search\_sku' cannot be defined if your Search Services 'sku' is set to 'free'.<br/>  The Semantic Search feature is only available in certain regions,<br/>  please see the product documentation for more information (https://learn.microsoft.com/azure/search/semantic-search-overview#availability-and-pricing). | `string` | `null` | no |
| <a name="input_sku"></a> [sku](#input\_sku) | (Required) The SKU which should be used for this Search Service. Possible values include<br/>'basic', 'free', 'standard', 'standard2', 'standard3', 'storage\_optimized\_l1' and 'storage\_optimized\_l2'.<br/>NOTE:<br/> - The 'basic' and 'free' SKUs provision the Search Service in a Shared Cluster - the 'standard' SKUs use a Dedicated Cluster.<br/> - The SKUs 'standard2', 'standard3', 'storage\_optimized\_l1' and 'storage\_optimized\_l2' are only available by submitting<br/>   a quota increase request to Microsoft. Please see the product documentation on how to submit a quota increase request. (https://learn.microsoft.com/azure/azure-resource-manager/troubleshooting/error-resource-quota?tabs=azure-cli)<br/> - SKU upgrades between Basic and Standard (S1, S2, S3) tiers from a lower tier to a higher tier<br/>   (e.g., Basic → S1, S1 → S2, S2 → S3) are supported without recreating the resource. And your region must support the higher tier.<br/>   All other SKU changes (downgrades, changes from/to Free tier, or changes to/from Storage Optimized tiers) will force creation of a new Search Service. | `string` | `"standard"` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | (Optional) Specifies a mapping of tags which should be assigned to this resource. | `map(any)` | `null` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_endpoint"></a> [endpoint](#output\_endpoint) | n/a |
| <a name="output_id"></a> [id](#output\_id) | n/a |
| <a name="output_name"></a> [name](#output\_name) | n/a |
| <a name="output_primary_key"></a> [primary\_key](#output\_primary\_key) | n/a |
| <a name="output_query_keys"></a> [query\_keys](#output\_query\_keys) | n/a |
| <a name="output_resource_group_name"></a> [resource\_group\_name](#output\_resource\_group\_name) | n/a |
| <a name="output_secondary_key"></a> [secondary\_key](#output\_secondary\_key) | n/a |
<!-- END_TF_DOCS -->
