# CommerceCheckout

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**status** | **String** | review: the temporary order waits for confirm; placed: the order is complete; payment: a payment gateway takes over; cancelled: the checkout stopped. | 
**orderId** | **Int** |  | 
**account** | [**CommerceAccount**](CommerceAccount.md) |  | 
**lines** | [CommerceLine] |  | 
**orderItems** | [CommerceOrderItem] |  | 
**totalIncVat** | **Double** |  | 
**totalExVat** | **Double** |  | 
**currency** | **String** |  | 
**redirectUrl** | **String** | Where the buyer pays, when the gateway gives one. | 
**message** | **String** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


