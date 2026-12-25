# EventsAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**eventsFeed**](EventsAPI.md#eventsfeed) | **GET** /events/feed | The events after a cursor that the requester may read, oldest first; without after: none, and the position of the end.
[**eventsKinds**](EventsAPI.md#eventskinds) | **GET** /events/kinds | The event kinds this requester may receive: the content kinds, the explicit ones and the kinds of packages.


# **eventsFeed**
```swift
    open class func eventsFeed(after: String? = nil, events: [String]? = nil, classes: [String]? = nil, subtreeId: Int? = nil, limit: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: EventsFeed?, _ error: Error?) -> Void)
```

The events after a cursor that the requester may read, oldest first; without after: none, and the position of the end.

Optional: part of the feature set events; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let after = "after_example" // String | The position of an earlier answer. (optional)
let events = ["inner_example"] // [String] | The kinds; none: the content kinds. Explicit and package kinds only by name. (optional)
let classes = ["inner_example"] // [String] |  (optional)
let subtreeId = 987 // Int | Only content at or below this node. (optional)
let limit = 987 // Int |  (optional) (default to 50)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The events after a cursor that the requester may read, oldest first; without after: none, and the position of the end.
EventsAPI.eventsFeed(after: after, events: events, classes: classes, subtreeId: subtreeId, limit: limit, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **after** | **String** | The position of an earlier answer. | [optional] 
 **events** | [**[String]**](String.md) | The kinds; none: the content kinds. Explicit and package kinds only by name. | [optional] 
 **classes** | [**[String]**](String.md) |  | [optional] 
 **subtreeId** | **Int** | Only content at or below this node. | [optional] 
 **limit** | **Int** |  | [optional] [default to 50]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EventsFeed**](EventsFeed.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **eventsKinds**
```swift
    open class func eventsKinds(ifNoneMatch: String? = nil, completion: @escaping (_ data: EventsKinds?, _ error: Error?) -> Void)
```

The event kinds this requester may receive: the content kinds, the explicit ones and the kinds of packages.

Optional: part of the feature set events; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The event kinds this requester may receive: the content kinds, the explicit ones and the kinds of packages.
EventsAPI.eventsKinds(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**EventsKinds**](EventsKinds.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

