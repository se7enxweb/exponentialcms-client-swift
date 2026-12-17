# BulkContentJobPlan

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **String** |  | 
**description** | **String** |  | 
**nodes** | **Int** | The nodes the operation touches. | 
**defaultMode** | **String** | What the admin would do ([ContentJobSettings] SynchronousLimit); the API always runs a job. | 
**nowAllowed** | **Bool** |  | 
**locks** | [BulkContentJobLock] |  | 
**lockedBy** | **String** | The job that holds one of the locks now: the job would be refused. | 
**params** | **JSONValue** | Free form: the parameters or result of the job type. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


