# EditorialFormField

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **Int** |  | 
**classAttributeId** | **Int** |  | 
**identifier** | **String** |  | 
**name** | **String** | The class attribute&#39;s name in the site&#39;s locale. | 
**description** | **String** |  | 
**datatype** | **String** |  | 
**category** | **String** | The class attribute&#39;s category (empty: the default one). | 
**_required** | **Bool** |  | 
**informationCollector** | **Bool** |  | 
**canTranslate** | **Bool** |  | 
**groupedInput** | **Bool** | The datatype&#39;s edit template has several inputs (a fieldset with a legend). | 
**hidden** | **Bool** | graphql.ini hides the field: no value is answered, and a client leaves the form to the PHP design. | 
**dataText** | **String** |  | 
**dataInt** | **Int** |  | 
**dataFloat** | **Double** |  | 
**account** | [**EditorialFormFieldAccount**](EditorialFormFieldAccount.md) |  | 
**settings** | [**EditorialFormFieldSettings**](EditorialFormFieldSettings.md) |  | 
**state** | **JSONValue** | What the datatype&#39;s edit template reads beyond the stored columns (expApiFormFieldState); null: the datatype answers none. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


