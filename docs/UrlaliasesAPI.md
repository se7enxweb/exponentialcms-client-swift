# UrlaliasesAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**urlaliasesNode**](UrlaliasesAPI.md#urlaliasesnode) | **GET** /urlaliases/nodes/{nodeId} | The addresses of a node: the generated one per language and its custom aliases, paged.
[**urlaliasesNodeAdd**](UrlaliasesAPI.md#urlaliasesnodeadd) | **POST** /urlaliases/nodes/{nodeId}/aliases | Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way.
[**urlaliasesNodeRemove**](UrlaliasesAPI.md#urlaliasesnoderemove) | **DELETE** /urlaliases/nodes/{nodeId}/aliases/{key} | Removes one custom alias of a node.
[**urlaliasesWildcards**](UrlaliasesAPI.md#urlaliaseswildcards) | **GET** /urlaliases/wildcards | The URL wildcards, by text and kind, as the wildcard page lists them.
[**urlaliasesWildcardsAdd**](UrlaliasesAPI.md#urlaliaseswildcardsadd) | **POST** /urlaliases/wildcards | Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern.
[**urlaliasesWildcardsRemove**](UrlaliasesAPI.md#urlaliaseswildcardsremove) | **DELETE** /urlaliases/wildcards/{id} | Removes one wildcard.


# **urlaliasesNode**
```swift
    open class func urlaliasesNode(nodeId: Int, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: UrlaliasesNode?, _ error: Error?) -> Void)
```

The addresses of a node: the generated one per language and its custom aliases, paged.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let limit = 987 // Int |  (optional) (default to 25)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The addresses of a node: the generated one per language and its custom aliases, paged.
UrlaliasesAPI.urlaliasesNode(nodeId: nodeId, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **limit** | **Int** |  | [optional] [default to 25]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**UrlaliasesNode**](UrlaliasesNode.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **urlaliasesNodeAdd**
```swift
    open class func urlaliasesNodeAdd(nodeId: Int, urlaliasesNodeAddRequest: UrlaliasesNodeAddRequest, completion: @escaping (_ data: UrlaliasesAdded?, _ error: Error?) -> Void)
```

Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let urlaliasesNodeAddRequest = urlaliasesNodeAdd_request(alias: "alias_example", language: "language_example", atRoot: false, redirects: false) // UrlaliasesNodeAddRequest | 

// Adds a custom alias to a node, as the URL alias page does; the text is cleaned up the same way.
UrlaliasesAPI.urlaliasesNodeAdd(nodeId: nodeId, urlaliasesNodeAddRequest: urlaliasesNodeAddRequest) { (response, error) in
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
 **urlaliasesNodeAddRequest** | [**UrlaliasesNodeAddRequest**](UrlaliasesNodeAddRequest.md) |  | 

### Return type

[**UrlaliasesAdded**](UrlaliasesAdded.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **urlaliasesNodeRemove**
```swift
    open class func urlaliasesNodeRemove(nodeId: Int, key: String, completion: @escaping (_ data: UrlaliasesRemoved?, _ error: Error?) -> Void)
```

Removes one custom alias of a node.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let key = "key_example" // String | 

// Removes one custom alias of a node.
UrlaliasesAPI.urlaliasesNodeRemove(nodeId: nodeId, key: key) { (response, error) in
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
 **key** | **String** |  | 

### Return type

[**UrlaliasesRemoved**](UrlaliasesRemoved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **urlaliasesWildcards**
```swift
    open class func urlaliasesWildcards(q: String? = nil, kind: Kind_urlaliasesWildcards? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: UrlaliasesWildcards?, _ error: Error?) -> Void)
```

The URL wildcards, by text and kind, as the wildcard page lists them.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let q = "q_example" // String | Text the pattern or the destination contains. (optional)
let kind = "kind_example" // String |  (optional) (default to .all)
let limit = 987 // Int |  (optional) (default to 25)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The URL wildcards, by text and kind, as the wildcard page lists them.
UrlaliasesAPI.urlaliasesWildcards(q: q, kind: kind, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **q** | **String** | Text the pattern or the destination contains. | [optional] 
 **kind** | **String** |  | [optional] [default to .all]
 **limit** | **Int** |  | [optional] [default to 25]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**UrlaliasesWildcards**](UrlaliasesWildcards.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **urlaliasesWildcardsAdd**
```swift
    open class func urlaliasesWildcardsAdd(urlaliasesWildcardsAddRequest: UrlaliasesWildcardsAddRequest, completion: @escaping (_ data: UrlaliasesWildcard?, _ error: Error?) -> Void)
```

Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let urlaliasesWildcardsAddRequest = urlaliasesWildcardsAdd_request(source: "source_example", destination: "destination_example", redirect: false) // UrlaliasesWildcardsAddRequest | 

// Creates a wildcard, as the wildcard page does: every {n} of the destination needs its n-th * in the pattern.
UrlaliasesAPI.urlaliasesWildcardsAdd(urlaliasesWildcardsAddRequest: urlaliasesWildcardsAddRequest) { (response, error) in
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
 **urlaliasesWildcardsAddRequest** | [**UrlaliasesWildcardsAddRequest**](UrlaliasesWildcardsAddRequest.md) |  | 

### Return type

[**UrlaliasesWildcard**](UrlaliasesWildcard.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **urlaliasesWildcardsRemove**
```swift
    open class func urlaliasesWildcardsRemove(id: Int, completion: @escaping (_ data: UrlaliasesRemoved?, _ error: Error?) -> Void)
```

Removes one wildcard.

Optional: part of the feature set urlaliases; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 

// Removes one wildcard.
UrlaliasesAPI.urlaliasesWildcardsRemove(id: id) { (response, error) in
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

[**UrlaliasesRemoved**](UrlaliasesRemoved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

