# OperationsAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**operationsGet**](OperationsAPI.md#operationsget) | **GET** /operations/{id} | One operation this request may call, with its input and output schema.
[**operationsList**](OperationsAPI.md#operationslist) | **GET** /operations | The sets and operations of the contract this request may call.


# **operationsGet**
```swift
    open class func operationsGet(id: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: OperationsDetail?, _ error: Error?) -> Void)
```

One operation this request may call, with its input and output schema.

Optional: part of the feature set operations; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = "id_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One operation this request may call, with its input and output schema.
OperationsAPI.operationsGet(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **id** | **String** |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**OperationsDetail**](OperationsDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **operationsList**
```swift
    open class func operationsList(_set: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: OperationsList?, _ error: Error?) -> Void)
```

The sets and operations of the contract this request may call.

Optional: part of the feature set operations; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let _set = "_set_example" // String | Only the operations of this set. (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The sets and operations of the contract this request may call.
OperationsAPI.operationsList(_set: _set, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **_set** | **String** | Only the operations of this set. | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**OperationsList**](OperationsList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

