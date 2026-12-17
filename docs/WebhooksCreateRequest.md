# WebhooksCreateRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** |  | 
**url** | **String** | http:// or https:// with a host, no user or password. | 
**events** | **Set<String>** | The events it wants (webhooks.eventKinds); none: every content event. | [optional] 
**siteAccesses** | **Set<String>** | Only events of these siteaccesses; none: all. | [optional] 
**classes** | **Set<String>** | Only events of these class identifiers; none: all but the excluded ones. | [optional] 
**subtrees** | **Set<Int>** | Only events below these node ids. | [optional] 
**delivery** | **String** |  | [optional] 
**enabled** | **Bool** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


