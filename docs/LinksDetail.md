# LinksDetail

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **Int** |  | 
**url** | **String** |  | 
**valid** | **Bool** | false: the link check (or an editor) found it broken. | 
**lastChecked** | **String** | ISO 8601; null: never checked. | 
**modified** | **String** | ISO 8601: the last change of the address or its state. | 
**usages** | [LinksUsage] | Published versions that link to it, of content the requester may read. | 
**hiddenUsages** | **Int** | Uses in content the requester may not read. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


