# ContentAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getContent**](ContentAPI.md#getcontent) | **GET** /content/{contentId} | Content by its id.
[**getContentByRemoteId**](ContentAPI.md#getcontentbyremoteid) | **GET** /content/remote/{remoteId} | Content by its remote id.
[**getLocation**](ContentAPI.md#getlocation) | **GET** /locations/{locationId} | The content at a location.
[**listChildren**](ContentAPI.md#listchildren) | **GET** /locations/{locationId}/children | The content below a location.
[**resolvePath**](ContentAPI.md#resolvepath) | **GET** /resolve | The content at a URL alias of the site (/about/company).
[**search**](ContentAPI.md#search) | **GET** /search | Search with the search engine of the site.


# **getContent**
```swift
    open class func getContent(contentId: Int, lang: String? = nil, imageAliases: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: Content?, _ error: Error?) -> Void)
```

Content by its id.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let contentId = 987 // Int | The content object id.
let lang = "lang_example" // String | The translation to read (eng-GB); default: the siteaccess languages in order. (optional)
let imageAliases = "imageAliases_example" // String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Content by its id.
ContentAPI.getContent(contentId: contentId, lang: lang, imageAliases: imageAliases, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **contentId** | **Int** | The content object id. | 
 **lang** | **String** | The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] 
 **imageAliases** | **String** | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**Content**](Content.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getContentByRemoteId**
```swift
    open class func getContentByRemoteId(remoteId: String, lang: String? = nil, imageAliases: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: Content?, _ error: Error?) -> Void)
```

Content by its remote id.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let remoteId = "remoteId_example" // String | The remote id of the content object.
let lang = "lang_example" // String | The translation to read (eng-GB); default: the siteaccess languages in order. (optional)
let imageAliases = "imageAliases_example" // String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Content by its remote id.
ContentAPI.getContentByRemoteId(remoteId: remoteId, lang: lang, imageAliases: imageAliases, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **remoteId** | **String** | The remote id of the content object. | 
 **lang** | **String** | The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] 
 **imageAliases** | **String** | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**Content**](Content.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getLocation**
```swift
    open class func getLocation(locationId: Int, lang: String? = nil, imageAliases: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: Content?, _ error: Error?) -> Void)
```

The content at a location.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let locationId = 987 // Int | The location (node) id.
let lang = "lang_example" // String | The translation to read (eng-GB); default: the siteaccess languages in order. (optional)
let imageAliases = "imageAliases_example" // String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The content at a location.
ContentAPI.getLocation(locationId: locationId, lang: lang, imageAliases: imageAliases, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **locationId** | **Int** | The location (node) id. | 
 **lang** | **String** | The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] 
 **imageAliases** | **String** | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**Content**](Content.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listChildren**
```swift
    open class func listChildren(locationId: Int, lang: String? = nil, imageAliases: String? = nil, limit: Int? = nil, offset: Int? = nil, cursor: String? = nil, sort: Sort_listChildren? = nil, order: Order_listChildren? = nil, _class: String? = nil, depth: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: ContentPage?, _ error: Error?) -> Void)
```

The content below a location.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let locationId = 987 // Int | The location (node) id.
let lang = "lang_example" // String | The translation to read (eng-GB); default: the siteaccess languages in order. (optional)
let imageAliases = "imageAliases_example" // String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). (optional)
let limit = 987 // Int | Items per page (rest.ini DefaultLimit, at most MaxLimit). (optional)
let offset = 987 // Int | Items to skip. (optional)
let cursor = "cursor_example" // String | The nextCursor of the page before (instead of offset). (optional)
let sort = "sort_example" // String | What the list is sorted by; default: the sorting of the parent location. (optional)
let order = "order_example" // String | ASC or DESC (with sort). (optional)
let _class = "_class_example" // String | Comma separated class identifiers: only these. (optional)
let depth = 987 // Int | How deep (default 1: the children). (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The content below a location.
ContentAPI.listChildren(locationId: locationId, lang: lang, imageAliases: imageAliases, limit: limit, offset: offset, cursor: cursor, sort: sort, order: order, _class: _class, depth: depth, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **locationId** | **Int** | The location (node) id. | 
 **lang** | **String** | The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] 
 **imageAliases** | **String** | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] 
 **limit** | **Int** | Items per page (rest.ini DefaultLimit, at most MaxLimit). | [optional] 
 **offset** | **Int** | Items to skip. | [optional] 
 **cursor** | **String** | The nextCursor of the page before (instead of offset). | [optional] 
 **sort** | **String** | What the list is sorted by; default: the sorting of the parent location. | [optional] 
 **order** | **String** | ASC or DESC (with sort). | [optional] 
 **_class** | **String** | Comma separated class identifiers: only these. | [optional] 
 **depth** | **Int** | How deep (default 1: the children). | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ContentPage**](ContentPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **resolvePath**
```swift
    open class func resolvePath(urlAlias: String? = nil, path: String? = nil, lang: String? = nil, imageAliases: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: Content?, _ error: Error?) -> Void)
```

The content at a URL alias of the site (/about/company).

Send urlAlias; path is the same parameter under its old name, deprecated. One of them is required (400 without).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let urlAlias = "urlAlias_example" // String | The URL alias; / is the root of the siteaccess. (optional)
let path = "path_example" // String | Deprecated since 6.0.15, use urlAlias: the URL alias; urlAlias wins when both are sent. (optional)
let lang = "lang_example" // String | The translation to read (eng-GB); default: the siteaccess languages in order. (optional)
let imageAliases = "imageAliases_example" // String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The content at a URL alias of the site (/about/company).
ContentAPI.resolvePath(urlAlias: urlAlias, path: path, lang: lang, imageAliases: imageAliases, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **urlAlias** | **String** | The URL alias; / is the root of the siteaccess. | [optional] 
 **path** | **String** | Deprecated since 6.0.15, use urlAlias: the URL alias; urlAlias wins when both are sent. | [optional] 
 **lang** | **String** | The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] 
 **imageAliases** | **String** | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**Content**](Content.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **search**
```swift
    open class func search(q: String, _class: String? = nil, parentLocationId: Int? = nil, lang: String? = nil, imageAliases: String? = nil, limit: Int? = nil, offset: Int? = nil, cursor: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: ContentPage?, _ error: Error?) -> Void)
```

Search with the search engine of the site.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let q = "q_example" // String | The words to search for.
let _class = "_class_example" // String | Comma separated class identifiers: only these. (optional)
let parentLocationId = 987 // Int | Only items below this location (default: the root of the siteaccess). (optional)
let lang = "lang_example" // String | The translation to read (eng-GB); default: the siteaccess languages in order. (optional)
let imageAliases = "imageAliases_example" // String | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). (optional)
let limit = 987 // Int | Items per page (rest.ini DefaultLimit, at most MaxLimit). (optional)
let offset = 987 // Int | Items to skip. (optional)
let cursor = "cursor_example" // String | The nextCursor of the page before (instead of offset). (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Search with the search engine of the site.
ContentAPI.search(q: q, _class: _class, parentLocationId: parentLocationId, lang: lang, imageAliases: imageAliases, limit: limit, offset: offset, cursor: cursor, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **q** | **String** | The words to search for. | 
 **_class** | **String** | Comma separated class identifiers: only these. | [optional] 
 **parentLocationId** | **Int** | Only items below this location (default: the root of the siteaccess). | [optional] 
 **lang** | **String** | The translation to read (eng-GB); default: the siteaccess languages in order. | [optional] 
 **imageAliases** | **String** | Comma separated image aliases each image field lists (default rest.ini ImageAliases[]). | [optional] 
 **limit** | **Int** | Items per page (rest.ini DefaultLimit, at most MaxLimit). | [optional] 
 **offset** | **Int** | Items to skip. | [optional] 
 **cursor** | **String** | The nextCursor of the page before (instead of offset). | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ContentPage**](ContentPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

