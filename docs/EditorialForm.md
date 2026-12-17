# EditorialForm

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**objectId** | **Int** |  | 
**version** | **Int** |  | 
**language** | **String** |  | 
**languageName** | **String** | The language&#39;s international name, as the form&#39;s language line shows it. | 
**initialLanguage** | **String** |  | 
**objectName** | **String** |  | 
**classIdentifier** | **String** |  | 
**className** | **String** |  | 
**classDescription** | **String** |  | 
**categories** | [**EditorialFormCategories**](EditorialFormCategories.md) |  | 
**additionalTemplates** | **[String]** | content.ini [EditSettings] AdditionalTemplates: the templates the form includes before its fields. | 
**formToken** | **String** | The session&#39;s form token (ezxform_token), null without the form token extension. | 
**redirectAfter** | **String** | The session&#39;s LastAccessesURI: where the kernel goes after publish or discard. | 
**fields** | [EditorialFormField] |  | 
**page** | [**EditorialFormPage**](EditorialFormPage.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


