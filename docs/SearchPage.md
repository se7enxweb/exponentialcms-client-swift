# SearchPage

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**requested** | **Bool** | A search was asked for (false: the empty page). | 
**engine** | **String** | kernel (the built-in engine) or ezfind. | 
**text** | **String** |  | 
**textShortened** | **Bool** |  | 
**failed** | **Bool** | The engine could not run the search. | 
**total** | **Int** |  | 
**offset** | **Int** |  | 
**limit** | **Int** | Hits per page. | 
**sort** | **String** | The sort order in effect (name_asc, modified_desc, ...). | 
**sorts** | **[String]** | The sort orders the engine offers, in the order of the filter bar. | 
**hasFilters** | **Bool** |  | 
**query** | **String** | This search as view parameters without the page: the suffix of the pager&#39;s addresses. | 
**chips** | [SearchPageLink] | The active filters, each linking to the search without it. | 
**spellcheck** | [**SearchPageLink**](SearchPageLink.md) |  | 
**subtrees** | **[Int]** | The node ids the search is limited to by the request. | 
**classGroups** | [SearchPageClassGroup] | The content type filter as the site&#39;s search page offers it ([SiteSearchSuggestSettings] ExcludeClasses, IncludeClasses; classes without hits left out where the engine counts them). | 
**hits** | [SearchPageHit] |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


