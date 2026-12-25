# CacheAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**cachePurge**](CacheAPI.md#cachepurge) | **POST** /cache/purge | Purges Exponential&#39;s HTTP caches by cache tags (or all); dryRun only reports what would be purged.
[**cacheStatus**](CacheAPI.md#cachestatus) | **GET** /cache/status | The role-aware HTTP cache (hits, misses, stores) and the API&#39;s response cache.


# **cachePurge**
```swift
    open class func cachePurge(cachePurgeRequest: CachePurgeRequest? = nil, completion: @escaping (_ data: CachePurge?, _ error: Error?) -> Void)
```

Purges Exponential's HTTP caches by cache tags (or all); dryRun only reports what would be purged.

Optional: part of the feature set cache; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let cachePurgeRequest = cachePurge_request(tags: ["tags_example"], all: false, dryRun: false) // CachePurgeRequest |  (optional)

// Purges Exponential's HTTP caches by cache tags (or all); dryRun only reports what would be purged.
CacheAPI.cachePurge(cachePurgeRequest: cachePurgeRequest) { (response, error) in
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
 **cachePurgeRequest** | [**CachePurgeRequest**](CachePurgeRequest.md) |  | [optional] 

### Return type

[**CachePurge**](CachePurge.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **cacheStatus**
```swift
    open class func cacheStatus(ifNoneMatch: String? = nil, completion: @escaping (_ data: CacheStatus?, _ error: Error?) -> Void)
```

The role-aware HTTP cache (hits, misses, stores) and the API's response cache.

Optional: part of the feature set cache; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The role-aware HTTP cache (hits, misses, stores) and the API's response cache.
CacheAPI.cacheStatus(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**CacheStatus**](CacheStatus.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

