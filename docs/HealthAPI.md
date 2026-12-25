# HealthAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**healthLive**](HealthAPI.md#healthlive) | **GET** /health/live | Whether the site answers at all (no database).
[**healthReady**](HealthAPI.md#healthready) | **GET** /health/ready | Whether the site can serve: database, var, cache and storage.
[**healthStatus**](HealthAPI.md#healthstatus) | **GET** /health/status | Versions, contract hashes, extensions, job queue, webhooks and search engine.


# **healthLive**
```swift
    open class func healthLive(ifNoneMatch: String? = nil, completion: @escaping (_ data: HealthLive?, _ error: Error?) -> Void)
```

Whether the site answers at all (no database).

Optional: part of the feature set health; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Whether the site answers at all (no database).
HealthAPI.healthLive(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**HealthLive**](HealthLive.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **healthReady**
```swift
    open class func healthReady(ifNoneMatch: String? = nil, completion: @escaping (_ data: HealthReady?, _ error: Error?) -> Void)
```

Whether the site can serve: database, var, cache and storage.

Answers 503 (unavailable) when a check fails. The checks are listed by name for users with setup/system_info only. Optional: part of the feature set health; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Whether the site can serve: database, var, cache and storage.
HealthAPI.healthReady(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**HealthReady**](HealthReady.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **healthStatus**
```swift
    open class func healthStatus(ifNoneMatch: String? = nil, completion: @escaping (_ data: HealthStatus?, _ error: Error?) -> Void)
```

Versions, contract hashes, extensions, job queue, webhooks and search engine.

Optional: part of the feature set health; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Versions, contract hashes, extensions, job queue, webhooks and search engine.
HealthAPI.healthStatus(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**HealthStatus**](HealthStatus.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

