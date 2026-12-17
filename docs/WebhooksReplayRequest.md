# WebhooksReplayRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**delivery** | **String** | One delivery (X-Exponential-Delivery). | [optional] 
**endpoint** | **String** | With from and to: the deliveries of this end point. | [optional] 
**from** | **Date** | ISO 8601, inclusive. | [optional] 
**to** | **Date** | ISO 8601, inclusive; at most 7 days after from. | [optional] 
**result** | **String** | Which deliveries of the range, by their last attempt. | [optional] [default to .gaveUp]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


