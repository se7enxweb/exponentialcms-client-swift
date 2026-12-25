# Migration

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**source** | **String** | kernel, site, or the extension it comes from. | 
**description** | **String** |  | 
**stage** | **String** |  | 
**file** | **String** | The file, relative to the root of the installation. | 
**state** | **String** | done, pending, not-needed, failed or unknown. | 
**detail** | **String** |  | 
**changed** | **Bool** | The file changed after it was applied. | 
**runId** | **String** | The run that recorded it last. | 
**finishedAt** | **String** | When that run finished it (ISO 8601). | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


