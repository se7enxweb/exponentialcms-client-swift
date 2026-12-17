# ContentclassesAttribute

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **Int** |  | 
**identifier** | **String** |  | 
**datatype** | **String** |  | 
**name** | **String** |  | 
**names** | **[String: String]** | Language code &#x3D;&gt; text; only the languages that have one. | 
**description** | **String** |  | 
**descriptions** | **[String: String]** | Language code &#x3D;&gt; text; only the languages that have one. | 
**placement** | **Int** | The order in the edit form. | 
**category** | **String** | The edit form tab (content.ini [ClassAttributeSettings]); null: the default. | 
**_required** | **Bool** |  | 
**searchable** | **Bool** |  | 
**translatable** | **Bool** |  | 
**informationCollector** | **Bool** |  | 
**inApi** | **Bool** | The content API serves the field (not in HiddenFieldList[] or HiddenDatatypeList[], the class in the API). | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


