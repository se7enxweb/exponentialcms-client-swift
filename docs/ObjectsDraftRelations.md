# ObjectsDraftRelations

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**objectId** | **Int** |  | 
**version** | **Int** |  | 
**changed** | **[Int]** | The ids added or removed. | 
**skipped** | **[Int]** | Ids left as they were: the object itself, a relation the draft has already (add), or one it does not have (remove). | 
**items** | [ObjectsRelation] | The draft&#39;s relations after the change (out), those the requester may read. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


