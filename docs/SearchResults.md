# SearchResults

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**query** | **String** |  | 
**total** | **Int** |  | 
**offset** | **Int** |  | 
**limit** | **Int** |  | 
**engine** | **String** | kernel (the built-in engine) or solr (ezfind). | 
**hits** | [SearchHit] |  | 
**facets** | [SearchFacet] |  | 
**facetsExact** | **Bool** | false when the kernel engine counted only the first FacetScanLimit hits. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


