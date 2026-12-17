# NavigationAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**navigationBreadcrumb**](NavigationAPI.md#navigationbreadcrumb) | **GET** /navigation/breadcrumb | The path from the site&#39;s root to a node, as the requester may read it.
[**navigationMenu**](NavigationAPI.md#navigationmenu) | **GET** /navigation/menu | The menu below a node (the site&#39;s root by default), up to four levels, as the parent sorts its children.


# **navigationBreadcrumb**
```swift
    open class func navigationBreadcrumb(nodeId: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: NavigationBreadcrumb?, _ error: Error?) -> Void)
```

The path from the site's root to a node, as the requester may read it.

Optional: part of the feature set navigation; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The path from the site's root to a node, as the requester may read it.
NavigationAPI.navigationBreadcrumb(nodeId: nodeId, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**NavigationBreadcrumb**](NavigationBreadcrumb.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **navigationMenu**
```swift
    open class func navigationMenu(rootNodeId: Int? = nil, kind: Kind_navigationMenu? = nil, classes: [String]? = nil, depth: Int? = nil, limit: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: NavigationMenu?, _ error: Error?) -> Void)
```

The menu below a node (the site's root by default), up to four levels, as the parent sorts its children.

Optional: part of the feature set navigation; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let rootNodeId = 987 // Int |  (optional)
let kind = "kind_example" // String | top or left: the classes of menu.ini [MenuContentSettings]; all: every class. (optional) (default to .top)
let classes = ["inner_example"] // [String] | These classes instead of the kind's. (optional)
let depth = 987 // Int |  (optional) (default to 1)
let limit = 987 // Int | Children per level at most. (optional) (default to 50)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The menu below a node (the site's root by default), up to four levels, as the parent sorts its children.
NavigationAPI.navigationMenu(rootNodeId: rootNodeId, kind: kind, classes: classes, depth: depth, limit: limit, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **rootNodeId** | **Int** |  | [optional] 
 **kind** | **String** | top or left: the classes of menu.ini [MenuContentSettings]; all: every class. | [optional] [default to .top]
 **classes** | [**[String]**](String.md) | These classes instead of the kind&#39;s. | [optional] 
 **depth** | **Int** |  | [optional] [default to 1]
 **limit** | **Int** | Children per level at most. | [optional] [default to 50]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**NavigationMenu**](NavigationMenu.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

