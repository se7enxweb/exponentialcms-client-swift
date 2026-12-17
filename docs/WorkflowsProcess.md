# WorkflowsProcess

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **Int** |  | 
**status** | [**WorkflowsStatus**](WorkflowsStatus.md) |  | 
**contentId** | **Int** |  | 
**version** | **Int** |  | 
**contentName** | **String** | null: the content is gone or the requester may not read it. | 
**contentExists** | **Bool** |  | 
**userId** | **Int** |  | 
**userName** | **String** |  | 
**workflowId** | **Int** |  | 
**workflowName** | **String** |  | 
**step** | [**WorkflowsStep**](WorkflowsStep.md) |  | 
**created** | **Date** |  | 
**modified** | **Date** |  | 
**stuck** | **Bool** | Not ended and idle for more than a day. | 
**approvalItemId** | **Int** | The collaboration item of an approval it waits in. | 
**waitingFor** | **String** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


