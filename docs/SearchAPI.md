# SearchAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**searchPage**](SearchAPI.md#searchpage) | **GET** /search/page | The site&#39;s search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \&quot;Did you mean\&quot;, the page of hits and the pager&#39;s numbers, from the same engine and settings.
[**searchQuery**](SearchAPI.md#searchquery) | **GET** /search/query | Search: hits with highlights, filters, sort and facets.
[**searchSavedAlertGet**](SearchAPI.md#searchsavedalertget) | **GET** /search/saved/{id}/alert | Whether a saved search of the requester has an alert, and when it last ran and told.
[**searchSavedAlertSet**](SearchAPI.md#searchsavedalertset) | **PUT** /search/saved/{id}/alert | Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day).
[**searchSavedCreate**](SearchAPI.md#searchsavedcreate) | **POST** /search/saved | Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name.
[**searchSavedDelete**](SearchAPI.md#searchsaveddelete) | **DELETE** /search/saved/{id} | Removes a saved search of the requester.
[**searchSavedList**](SearchAPI.md#searchsavedlist) | **GET** /search/saved | The requester&#39;s saved searches.
[**searchSavedRun**](SearchAPI.md#searchsavedrun) | **GET** /search/saved/{id}/run | Runs a saved search: the hits as search.query answers them.
[**searchSimilar**](SearchAPI.md#searchsimilar) | **GET** /search/similar | Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself.
[**searchSpell**](SearchAPI.md#searchspell) | **GET** /search/spell | Spelling: the text as the engine&#39;s spell checker corrects it (ezfind); the kernel&#39;s engine has none and answers supported false.
[**searchSuggest**](SearchAPI.md#searchsuggest) | **GET** /search/suggest | Type-ahead: titles of content and phrases others searched for that start like the text.
[**searchTop**](SearchAPI.md#searchtop) | **GET** /search/top | The phrases searched for most, with how many hits they got on average.


# **searchPage**
```swift
    open class func searchPage(path: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: SearchPage?, _ error: Error?) -> Void)
```

The site's search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \"Did you mean\", the page of hits and the pager's numbers, from the same engine and settings.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let path = "path_example" // String | The view parameters of the address after content/search, e.g. /(text)/easter/(class)/2,16/(offset)/10; empty: the empty search page. (optional) (default to "")
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The site's search page (content/search) as its template sees it: the search of view parameters, the filter bar (content types, sort orders), the active filters, \"Did you mean\", the page of hits and the pager's numbers, from the same engine and settings.
SearchAPI.searchPage(path: path, ifNoneMatch: ifNoneMatch) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **path** | **String** | The view parameters of the address after content/search, e.g. /(text)/easter/(class)/2,16/(offset)/10; empty: the empty search page. | [optional] [default to &quot;&quot;]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchPage**](SearchPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchQuery**
```swift
    open class func searchQuery(q: String? = nil, classes: [String]? = nil, subtree: [Int]? = nil, sections: [Int]? = nil, publishedAfter: String? = nil, publishedBefore: String? = nil, language: String? = nil, sort: Sort_searchQuery? = nil, facets: [Facets_searchQuery]? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: SearchResults?, _ error: Error?) -> Void)
```

Search: hits with highlights, filters, sort and facets.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let q = "q_example" // String | The text; empty finds everything the filters allow. (optional)
let classes = ["inner_example"] // [String] | Class identifiers. (optional)
let subtree = [123] // [Int] | Node ids: only below these. (optional)
let sections = [123] // [Int] | Section ids. (optional)
let publishedAfter = "publishedAfter_example" // String | ISO 8601 date or time. (optional)
let publishedBefore = "publishedBefore_example" // String | ISO 8601 date or time. (optional)
let language = "language_example" // String |  (optional)
let sort = "sort_example" // String |  (optional) (default to .relevance)
let facets = ["facets_example"] // [String] |  (optional)
let limit = 987 // Int |  (optional) (default to 10)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Search: hits with highlights, filters, sort and facets.
SearchAPI.searchQuery(q: q, classes: classes, subtree: subtree, sections: sections, publishedAfter: publishedAfter, publishedBefore: publishedBefore, language: language, sort: sort, facets: facets, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String** | The text; empty finds everything the filters allow. | [optional] 
 **classes** | [**[String]**](String.md) | Class identifiers. | [optional] 
 **subtree** | [**[Int]**](Int.md) | Node ids: only below these. | [optional] 
 **sections** | [**[Int]**](Int.md) | Section ids. | [optional] 
 **publishedAfter** | **String** | ISO 8601 date or time. | [optional] 
 **publishedBefore** | **String** | ISO 8601 date or time. | [optional] 
 **language** | **String** |  | [optional] 
 **sort** | **String** |  | [optional] [default to .relevance]
 **facets** | [**[String]**](String.md) |  | [optional] 
 **limit** | **Int** |  | [optional] [default to 10]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchResults**](SearchResults.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSavedAlertGet**
```swift
    open class func searchSavedAlertGet(id: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: SearchSavedAlert?, _ error: Error?) -> Void)
```

Whether a saved search of the requester has an alert, and when it last ran and told.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Whether a saved search of the requester has an alert, and when it last ran and told.
SearchAPI.searchSavedAlertGet(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchSavedAlert**](SearchSavedAlert.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSavedAlertSet**
```swift
    open class func searchSavedAlertSet(id: Int, searchSavedAlertSetRequest: SearchSavedAlertSetRequest, completion: @escaping (_ data: SearchSavedAlert?, _ error: Error?) -> Void)
```

Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day).

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let searchSavedAlertSetRequest = searchSavedAlertSet_request(enabled: false) // SearchSavedAlertSetRequest | 

// Switches the alert of a saved search on or off: a user notification when new hits are published (cronjob searchalerts.php, at most AlertNotificationsPerDay a day).
SearchAPI.searchSavedAlertSet(id: id, searchSavedAlertSetRequest: searchSavedAlertSetRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** |  | 
 **searchSavedAlertSetRequest** | [**SearchSavedAlertSetRequest**](SearchSavedAlertSetRequest.md) |  | 

### Return type

[**SearchSavedAlert**](SearchSavedAlert.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSavedCreate**
```swift
    open class func searchSavedCreate(searchSavedCreateRequest: SearchSavedCreateRequest, completion: @escaping (_ data: SearchSaved?, _ error: Error?) -> Void)
```

Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let searchSavedCreateRequest = searchSavedCreate_request(q: "q_example", name: "name_example", sectionId: 123, subtreeId: 123, folderId: 123) // SearchSavedCreateRequest | 

// Saves a search (text, section, subtree) under a name; the same search again keeps one entry and takes the new name.
SearchAPI.searchSavedCreate(searchSavedCreateRequest: searchSavedCreateRequest) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **searchSavedCreateRequest** | [**SearchSavedCreateRequest**](SearchSavedCreateRequest.md) |  | 

### Return type

[**SearchSaved**](SearchSaved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSavedDelete**
```swift
    open class func searchSavedDelete(id: Int, completion: @escaping (_ data: SearchSavedRemoved?, _ error: Error?) -> Void)
```

Removes a saved search of the requester.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 

// Removes a saved search of the requester.
SearchAPI.searchSavedDelete(id: id) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** |  | 

### Return type

[**SearchSavedRemoved**](SearchSavedRemoved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSavedList**
```swift
    open class func searchSavedList(ifNoneMatch: String? = nil, completion: @escaping (_ data: SearchSavedList?, _ error: Error?) -> Void)
```

The requester's saved searches.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The requester's saved searches.
SearchAPI.searchSavedList(ifNoneMatch: ifNoneMatch) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchSavedList**](SearchSavedList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSavedRun**
```swift
    open class func searchSavedRun(id: Int, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: SearchResults?, _ error: Error?) -> Void)
```

Runs a saved search: the hits as search.query answers them.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let limit = 987 // Int |  (optional) (default to 10)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Runs a saved search: the hits as search.query answers them.
SearchAPI.searchSavedRun(id: id, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **Int** |  | 
 **limit** | **Int** |  | [optional] [default to 10]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchResults**](SearchResults.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSimilar**
```swift
    open class func searchSimilar(nodeId: Int, classes: [String]? = nil, sameClass: Bool? = nil, limit: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: SearchSimilar?, _ error: Error?) -> Void)
```

Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let classes = ["inner_example"] // [String] | Class identifiers; default: every class the contract shows the requester. (optional)
let sameClass = true // Bool | true: only content of the location's class. (optional)
let limit = 987 // Int |  (optional) (default to 5)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Similar content: the telling words of a location the requester may read, searched again; hits by read rights, never the location itself.
SearchAPI.searchSimilar(nodeId: nodeId, classes: classes, sameClass: sameClass, limit: limit, ifNoneMatch: ifNoneMatch) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **nodeId** | **Int** |  | 
 **classes** | [**[String]**](String.md) | Class identifiers; default: every class the contract shows the requester. | [optional] 
 **sameClass** | **Bool** | true: only content of the location&#39;s class. | [optional] 
 **limit** | **Int** |  | [optional] [default to 5]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchSimilar**](SearchSimilar.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSpell**
```swift
    open class func searchSpell(q: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: SearchSpelling?, _ error: Error?) -> Void)
```

Spelling: the text as the engine's spell checker corrects it (ezfind); the kernel's engine has none and answers supported false.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let q = "q_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Spelling: the text as the engine's spell checker corrects it (ezfind); the kernel's engine has none and answers supported false.
SearchAPI.searchSpell(q: q, ifNoneMatch: ifNoneMatch) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String** |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchSpelling**](SearchSpelling.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchSuggest**
```swift
    open class func searchSuggest(q: String, limit: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: SearchSuggestions?, _ error: Error?) -> Void)
```

Type-ahead: titles of content and phrases others searched for that start like the text.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let q = "q_example" // String | 
let limit = 987 // Int |  (optional) (default to 6)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Type-ahead: titles of content and phrases others searched for that start like the text.
SearchAPI.searchSuggest(q: q, limit: limit, ifNoneMatch: ifNoneMatch) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **q** | **String** |  | 
 **limit** | **Int** |  | [optional] [default to 6]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchSuggestions**](SearchSuggestions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchTop**
```swift
    open class func searchTop(limit: Int? = nil, offset: Int? = nil, zeroHits: Bool? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: SearchTopPhrases?, _ error: Error?) -> Void)
```

The phrases searched for most, with how many hits they got on average.

Optional: part of the feature set search; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let limit = 987 // Int |  (optional) (default to 20)
let offset = 987 // Int |  (optional) (default to 0)
let zeroHits = true // Bool | true: only phrases that found nothing (content to write). (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The phrases searched for most, with how many hits they got on average.
SearchAPI.searchTop(limit: limit, offset: offset, zeroHits: zeroHits, ifNoneMatch: ifNoneMatch) { (response, error) in
    guard error == nil else {
        print(error)
        return
    }

    if (response) {
        dump(response)
    }
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **Int** |  | [optional] [default to 20]
 **offset** | **Int** |  | [optional] [default to 0]
 **zeroHits** | **Bool** | true: only phrases that found nothing (content to write). | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SearchTopPhrases**](SearchTopPhrases.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

