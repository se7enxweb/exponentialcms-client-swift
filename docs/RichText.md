# RichText

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**html** | **String** | Rendered HTML, as the site shows it. | 
**text** | **String** | Plain text. | 
**xml** | **String** | The stored XML. | 
**links** | [RichTextLink] | Every link of the stored XML, in the order of the document, with the address the site links to (resolved with the reader&#39;s rights; at most 500 links are resolved, the others have href null). The same as RichText.links in GraphQL. | 
**customTags** | [RichTextCustomTag] | The custom tags of the stored XML as data, in the order of the document. The same as RichText.customTags in GraphQL. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


