# CollaborationItemDetail

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **Int** |  | 
**type** | **String** |  | 
**typeName** | **String** |  | 
**state** | **String** |  | 
**title** | **String** |  | 
**objectId** | **Int** |  | 
**version** | **Int** |  | 
**authorId** | **Int** |  | 
**authorName** | **String** | The name of the user who started the item. | 
**isCreator** | **Bool** |  | 
**isApprover** | **Bool** |  | 
**unread** | **Bool** | Not opened since it changed, or messages of others not read. | 
**unreadMessages** | **Int** |  | 
**messageCount** | **Int** |  | 
**groupId** | **Int** | The requester&#39;s group the item is filed in (0: none). | 
**groupTitle** | **String** |  | 
**created** | **String** | ISO 8601. | 
**modified** | **String** | ISO 8601. | 
**isParticipant** | **Bool** | false: a filter of collaboration/item/access let the requester in. | 
**participants** | [CollaborationParticipant] |  | 
**messages** | [CollaborationMessage] | Oldest first. | 
**messageTotal** | **Int** |  | 
**messageOffset** | **Int** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


