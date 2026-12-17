# ContentclassesClass

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **Int** |  | 
**identifier** | **String** |  | 
**remoteId** | **String** |  | 
**name** | **String** |  | 
**names** | **[String: String]** | Language code &#x3D;&gt; text; only the languages that have one. | 
**description** | **String** |  | 
**descriptions** | **[String: String]** | Language code &#x3D;&gt; text; only the languages that have one. | 
**groups** | [ContentclassesGroupRef] |  | 
**isContainer** | **Bool** |  | 
**alwaysAvailable** | **Bool** |  | 
**initialLanguage** | **String** |  | 
**objectNamePattern** | **String** | As stored, e.g. &lt;short_title|title&gt;. | 
**urlAliasPattern** | **String** | As stored; empty: the object name pattern. | 
**sortField** | **String** | The default sort of the children of a new node; null: a number this installation does not know. | 
**sortOrder** | **String** |  | 
**objectCount** | **Int** |  | 
**inApi** | **Bool** |  | 
**creatorId** | **Int** |  | 
**modifierId** | **Int** |  | 
**created** | **Date** |  | 
**modified** | **Date** |  | 
**draft** | [**ContentclassesDraft**](ContentclassesDraft.md) |  | 
**attributes** | [ContentclassesAttribute] |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


