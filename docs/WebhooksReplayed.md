# WebhooksReplayed

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**delivery** | **String** |  | 
**endpoint** | **String** |  | 
**queued** | **Bool** |  | 
**reason** | **String** | Why it was not queued, null when it was: pending (still waiting in the outbox), not_found, endpoint_gone, event_gone (no longer in the event journal, or a test ping), recipient_only, not_wanted (the end point no longer asks for it), not_written. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


