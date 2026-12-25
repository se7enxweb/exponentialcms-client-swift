# SeoAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**seoAlternates**](SeoAPI.md#seoalternates) | **GET** /seo/alternates/{nodeId} | The address of a location in each language it is translated into (hreflang).
[**seoRedirects**](SeoAPI.md#seoredirects) | **GET** /seo/redirects | The redirects of old addresses (exp_url_redirect), newest change first.
[**seoResolve**](SeoAPI.md#seoresolve) | **GET** /seo/resolve | What the site does with an address: content, a redirect with its status and target, a module, or not found.
[**seoSitemap**](SeoAPI.md#seositemap) | **GET** /seo/sitemap | The visible locations of a subtree the requester may read, paged, with address and last change.


# **seoAlternates**
```swift
    open class func seoAlternates(nodeId: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: SeoAlternates?, _ error: Error?) -> Void)
```

The address of a location in each language it is translated into (hreflang).

Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The address of a location in each language it is translated into (hreflang).
SeoAPI.seoAlternates(nodeId: nodeId, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SeoAlternates**](SeoAlternates.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **seoRedirects**
```swift
    open class func seoRedirects(limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: SeoRedirects?, _ error: Error?) -> Void)
```

The redirects of old addresses (exp_url_redirect), newest change first.

Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let limit = 987 // Int |  (optional) (default to 100)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The redirects of old addresses (exp_url_redirect), newest change first.
SeoAPI.seoRedirects(limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **limit** | **Int** |  | [optional] [default to 100]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SeoRedirects**](SeoRedirects.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **seoResolve**
```swift
    open class func seoResolve(path: String, query: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: SeoResolution?, _ error: Error?) -> Void)
```

What the site does with an address: content, a redirect with its status and target, a module, or not found.

Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let path = "path_example" // String | The path inside the siteaccess (/about/company); / is the start page.
let query = "query_example" // String | The query of the address, for redirects of old addresses with one (id=12). (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// What the site does with an address: content, a redirect with its status and target, a module, or not found.
SeoAPI.seoResolve(path: path, query: query, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **path** | **String** | The path inside the siteaccess (/about/company); / is the start page. | 
 **query** | **String** | The query of the address, for redirects of old addresses with one (id&#x3D;12). | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SeoResolution**](SeoResolution.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **seoSitemap**
```swift
    open class func seoSitemap(subtree: Int? = nil, classes: [String]? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: SeoSitemap?, _ error: Error?) -> Void)
```

The visible locations of a subtree the requester may read, paged, with address and last change.

Optional: part of the feature set seo; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let subtree = 987 // Int | A node id (default: the root node of the siteaccess). (optional)
let classes = ["inner_example"] // [String] |  (optional)
let limit = 987 // Int |  (optional) (default to 500)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The visible locations of a subtree the requester may read, paged, with address and last change.
SeoAPI.seoSitemap(subtree: subtree, classes: classes, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **subtree** | **Int** | A node id (default: the root node of the siteaccess). | [optional] 
 **classes** | [**[String]**](String.md) |  | [optional] 
 **limit** | **Int** |  | [optional] [default to 500]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SeoSitemap**](SeoSitemap.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

