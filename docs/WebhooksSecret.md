# WebhooksSecret

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** |  | 
**secret** | **String** | The new signing secret, shown this once and never again. | 
**graceUntil** | **String** | ISO 8601: until then every delivery is signed with the old secret too (two sha256&#x3D; values); null: the old secret is gone now. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


