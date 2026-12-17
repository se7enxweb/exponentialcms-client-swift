# WebhooksAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**webhooksCreate**](WebhooksAPI.md#webhookscreate) | **POST** /webhooks/endpoints | Adds an end point, kept in the database, as Setup &gt; GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again.
[**webhooksDelete**](WebhooksAPI.md#webhooksdelete) | **DELETE** /webhooks/endpoints/{name} | Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run.
[**webhooksDeliveries**](WebhooksAPI.md#webhooksdeliveries) | **GET** /webhooks/deliveries | The delivery log, newest first, by end point and result.
[**webhooksEventKinds**](WebhooksAPI.md#webhookseventkinds) | **GET** /webhooks/event-kinds | Every event kind an end point can ask for: content, explicit, test and package kinds.
[**webhooksGet**](WebhooksAPI.md#webhooksget) | **GET** /webhooks/endpoints/{name} | One webhook end point.
[**webhooksList**](WebhooksAPI.md#webhookslist) | **GET** /webhooks/endpoints | The webhook end points with their state, waiting and failed deliveries.
[**webhooksReplay**](WebhooksAPI.md#webhooksreplay) | **POST** /webhooks/deliveries/replay | Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient.
[**webhooksSecretRotate**](WebhooksAPI.md#webhookssecretrotate) | **POST** /webhooks/endpoints/{name}/secret | Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it.
[**webhooksTest**](WebhooksAPI.md#webhookstest) | **POST** /webhooks/endpoints/{name}/test | Send a signed ping to an end point now and answer what the receiver said.
[**webhooksUpdate**](WebhooksAPI.md#webhooksupdate) | **PATCH** /webhooks/endpoints/{name} | Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it).


# **webhooksCreate**
```swift
    open class func webhooksCreate(webhooksCreateRequest: WebhooksCreateRequest, completion: @escaping (_ data: WebhooksSaved?, _ error: Error?) -> Void)
```

Adds an end point, kept in the database, as Setup > GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let webhooksCreateRequest = webhooksCreate_request(name: "name_example", url: "url_example", events: ["events_example"], siteAccesses: ["siteAccesses_example"], classes: ["classes_example"], subtrees: [123], delivery: "delivery_example", enabled: false) // WebhooksCreateRequest | 

// Adds an end point, kept in the database, as Setup > GraphQL does; its signing secret is made, kept in the secret store and answered this once, never again.
WebhooksAPI.webhooksCreate(webhooksCreateRequest: webhooksCreateRequest) { (response, error) in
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
 **webhooksCreateRequest** | [**WebhooksCreateRequest**](WebhooksCreateRequest.md) |  | 

### Return type

[**WebhooksSaved**](WebhooksSaved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksDelete**
```swift
    open class func webhooksDelete(name: String, completion: @escaping (_ data: WebhooksDeleted?, _ error: Error?) -> Void)
```

Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let name = "name_example" // String | 

// Removes an end point and its own signing secret; deliveries still waiting for it are given up at the next run.
WebhooksAPI.webhooksDelete(name: name) { (response, error) in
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

### Return type

[**WebhooksDeleted**](WebhooksDeleted.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksDeliveries**
```swift
    open class func webhooksDeliveries(endpoint: String? = nil, result: Result_webhooksDeliveries? = nil, limit: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: WebhooksDeliveries?, _ error: Error?) -> Void)
```

The delivery log, newest first, by end point and result.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let endpoint = "endpoint_example" // String |  (optional)
let result = "result_example" // String |  (optional)
let limit = 987 // Int |  (optional) (default to 50)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The delivery log, newest first, by end point and result.
WebhooksAPI.webhooksDeliveries(endpoint: endpoint, result: result, limit: limit, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **endpoint** | **String** |  | [optional] 
 **result** | **String** |  | [optional] 
 **limit** | **Int** |  | [optional] [default to 50]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WebhooksDeliveries**](WebhooksDeliveries.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksEventKinds**
```swift
    open class func webhooksEventKinds(ifNoneMatch: String? = nil, completion: @escaping (_ data: WebhooksEventKinds?, _ error: Error?) -> Void)
```

Every event kind an end point can ask for: content, explicit, test and package kinds.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Every event kind an end point can ask for: content, explicit, test and package kinds.
WebhooksAPI.webhooksEventKinds(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**WebhooksEventKinds**](WebhooksEventKinds.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksGet**
```swift
    open class func webhooksGet(name: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: WebhooksEndpoint?, _ error: Error?) -> Void)
```

One webhook end point.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let name = "name_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One webhook end point.
WebhooksAPI.webhooksGet(name: name, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**WebhooksEndpoint**](WebhooksEndpoint.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksList**
```swift
    open class func webhooksList(ifNoneMatch: String? = nil, completion: @escaping (_ data: WebhooksEndpoints?, _ error: Error?) -> Void)
```

The webhook end points with their state, waiting and failed deliveries.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The webhook end points with their state, waiting and failed deliveries.
WebhooksAPI.webhooksList(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**WebhooksEndpoints**](WebhooksEndpoints.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksReplay**
```swift
    open class func webhooksReplay(webhooksReplayRequest: WebhooksReplayRequest? = nil, completion: @escaping (_ data: WebhooksReplay?, _ error: Error?) -> Void)
```

Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let webhooksReplayRequest = webhooksReplay_request(delivery: "delivery_example", endpoint: "endpoint_example", from: Date(), to: Date(), result: "result_example") // WebhooksReplayRequest |  (optional)

// Sends a delivery again with its own delivery id (receivers de-duplicate by it), or the deliveries of an end point in a time range; never an event for one recipient.
WebhooksAPI.webhooksReplay(webhooksReplayRequest: webhooksReplayRequest) { (response, error) in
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
 **webhooksReplayRequest** | [**WebhooksReplayRequest**](WebhooksReplayRequest.md) |  | [optional] 

### Return type

[**WebhooksReplay**](WebhooksReplay.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksSecretRotate**
```swift
    open class func webhooksSecretRotate(name: String, webhooksSecretRotateRequest: WebhooksSecretRotateRequest? = nil, completion: @escaping (_ data: WebhooksSecret?, _ error: Error?) -> Void)
```

Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let name = "name_example" // String | 
let webhooksSecretRotateRequest = webhooksSecretRotate_request(graceSeconds: 123) // WebhooksSecretRotateRequest |  (optional)

// Replaces the signing secret of an end point with a new one, answered this once; every delivery from now on is signed with it.
WebhooksAPI.webhooksSecretRotate(name: name, webhooksSecretRotateRequest: webhooksSecretRotateRequest) { (response, error) in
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
 **webhooksSecretRotateRequest** | [**WebhooksSecretRotateRequest**](WebhooksSecretRotateRequest.md) |  | [optional] 

### Return type

[**WebhooksSecret**](WebhooksSecret.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksTest**
```swift
    open class func webhooksTest(name: String, completion: @escaping (_ data: WebhooksTestResult?, _ error: Error?) -> Void)
```

Send a signed ping to an end point now and answer what the receiver said.

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let name = "name_example" // String | 

// Send a signed ping to an end point now and answer what the receiver said.
WebhooksAPI.webhooksTest(name: name) { (response, error) in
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

### Return type

[**WebhooksTestResult**](WebhooksTestResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **webhooksUpdate**
```swift
    open class func webhooksUpdate(name: String, webhooksUpdateRequest: WebhooksUpdateRequest? = nil, completion: @escaping (_ data: WebhooksSaved?, _ error: Error?) -> Void)
```

Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it).

Optional: part of the feature set webhooks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let name = "name_example" // String | 
let webhooksUpdateRequest = webhooksUpdate_request(url: "url_example", events: ["events_example"], siteAccesses: ["siteAccesses_example"], classes: ["classes_example"], subtrees: [123], delivery: "delivery_example", enabled: false) // WebhooksUpdateRequest |  (optional)

// Changes an end point: what is named is replaced, the rest stays; the signing secret stays (webhooks.secret.rotate replaces it).
WebhooksAPI.webhooksUpdate(name: name, webhooksUpdateRequest: webhooksUpdateRequest) { (response, error) in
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
 **webhooksUpdateRequest** | [**WebhooksUpdateRequest**](WebhooksUpdateRequest.md) |  | [optional] 

### Return type

[**WebhooksSaved**](WebhooksSaved.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

