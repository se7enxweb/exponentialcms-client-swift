# MigrationRun

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**state** | **String** |  | 
**startedAt** | **String** |  | 
**finishedAt** | **String** |  | 
**runBy** | **String** | Who ran it: cli or web, and the system user. | 
**environment** | **String** |  | 
**captionBefore** | **String** | The caption taken before the run. | 
**captionAfter** | **String** |  | 
**commitId** | **String** |  | 
**tagName** | **String** |  | 
**pushState** | **String** |  | 
**message** | **String** |  | 
**migrations** | [MigrationRunEntry] | The migrations the run wrote (only when one run is asked for: migrationRun). | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


