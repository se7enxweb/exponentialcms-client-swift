# FeedsAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**feedsItems**](FeedsAPI.md#feedsitems) | **GET** /feeds/feeds/{name} | One feed as JSON Feed 1.1, the same items as its public address.
[**feedsList**](FeedsAPI.md#feedslist) | **GET** /feeds/feeds | The active feeds with their public address.


# **feedsItems**
```swift
    open class func feedsItems(name: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: FeedsJsonFeed?, _ error: Error?) -> Void)
```

One feed as JSON Feed 1.1, the same items as its public address.

Optional: part of the feature set feeds; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let name = "name_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One feed as JSON Feed 1.1, the same items as its public address.
FeedsAPI.feedsItems(name: name, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **name** | **String** |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**FeedsJsonFeed**](FeedsJsonFeed.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **feedsList**
```swift
    open class func feedsList(ifNoneMatch: String? = nil, completion: @escaping (_ data: FeedsFeeds?, _ error: Error?) -> Void)
```

The active feeds with their public address.

Optional: part of the feature set feeds; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The active feeds with their public address.
FeedsAPI.feedsList(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**FeedsFeeds**](FeedsFeeds.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

