# CommerceBasket

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**token** | **String** | Only from commerce.basket.create for an anonymous client: send it back in the header X-Exponential-Basket. | 
**currency** | **String** |  | 
**lines** | [CommerceLine] |  | 
**vat** | [CommerceVatGroup] |  | 
**totals** | [**CommerceTotals**](CommerceTotals.md) |  | 
**vatKnown** | **Bool** | The VAT is known (a dynamic VAT needs the buyer&#39;s country). | 
**checkoutOrderId** | **Int** | The temporary order of a running checkout. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


