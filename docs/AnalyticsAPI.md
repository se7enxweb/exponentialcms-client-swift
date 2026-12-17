# AnalyticsAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**analyticsPopular**](AnalyticsAPI.md#analyticspopular) | **GET** /analytics/popular | The most viewed locations of a subtree that the requester may read.
[**analyticsPublishing**](AnalyticsAPI.md#analyticspublishing) | **GET** /analytics/publishing | Content published per day and class over a period (up to 366 days).
[**analyticsViews**](AnalyticsAPI.md#analyticsviews) | **GET** /analytics/views/{nodeId} | The view count of a location.


# **analyticsPopular**
```swift
    open class func analyticsPopular(subtree: Int? = nil, classes: [String]? = nil, limit: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: AnalyticsPopular?, _ error: Error?) -> Void)
```

The most viewed locations of a subtree that the requester may read.

Optional: part of the feature set analytics; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let subtree = 987 // Int |  (optional) (default to 2)
let classes = ["inner_example"] // [String] |  (optional)
let limit = 987 // Int |  (optional) (default to 10)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The most viewed locations of a subtree that the requester may read.
AnalyticsAPI.analyticsPopular(subtree: subtree, classes: classes, limit: limit, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **subtree** | **Int** |  | [optional] [default to 2]
 **classes** | [**[String]**](String.md) |  | [optional] 
 **limit** | **Int** |  | [optional] [default to 10]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AnalyticsPopular**](AnalyticsPopular.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **analyticsPublishing**
```swift
    open class func analyticsPublishing(from: String, to: String, classes: [String]? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: AnalyticsPublishing?, _ error: Error?) -> Void)
```

Content published per day and class over a period (up to 366 days).

Optional: part of the feature set analytics; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let from = "from_example" // String | 
let to = "to_example" // String | 
let classes = ["inner_example"] // [String] |  (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Content published per day and class over a period (up to 366 days).
AnalyticsAPI.analyticsPublishing(from: from, to: to, classes: classes, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **from** | **String** |  | 
 **to** | **String** |  | 
 **classes** | [**[String]**](String.md) |  | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AnalyticsPublishing**](AnalyticsPublishing.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **analyticsViews**
```swift
    open class func analyticsViews(nodeId: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: AnalyticsViewCount?, _ error: Error?) -> Void)
```

The view count of a location.

Optional: part of the feature set analytics; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The view count of a location.
AnalyticsAPI.analyticsViews(nodeId: nodeId, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**AnalyticsViewCount**](AnalyticsViewCount.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

