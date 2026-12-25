# ViewAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**viewResolve**](ViewAPI.md#viewresolve) | **GET** /view/resolve | The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve.


# **viewResolve**
```swift
    open class func viewResolve(path: String? = nil, nodeId: Int? = nil, viewMode: String? = nil, query: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: ViewResolution?, _ error: Error?) -> Void)
```

The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve.

Optional: part of the feature set view; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let path = "path_example" // String | The path inside the siteaccess, with view parameters if any (/about/(offset)/10); / is the start page. (optional)
let nodeId = 987 // Int | A location instead of a path. (optional)
let viewMode = "viewMode_example" // String | The view mode (full, line, embed ...); default full, or the mode a path content/view/<mode>/<id> names. (optional)
let query = "query_example" // String | The query of the address, for redirects of old addresses with one. (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The view of an address or a location as the site renders it: the location, the view mode, the template override content/view picks, the view parameters; redirects and not found as seo.resolve.
ViewAPI.viewResolve(path: path, nodeId: nodeId, viewMode: viewMode, query: query, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **path** | **String** | The path inside the siteaccess, with view parameters if any (/about/(offset)/10); / is the start page. | [optional] 
 **nodeId** | **Int** | A location instead of a path. | [optional] 
 **viewMode** | **String** | The view mode (full, line, embed ...); default full, or the mode a path content/view/&lt;mode&gt;/&lt;id&gt; names. | [optional] 
 **query** | **String** | The query of the address, for redirects of old addresses with one. | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ViewResolution**](ViewResolution.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

