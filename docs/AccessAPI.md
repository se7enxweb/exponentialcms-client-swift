# AccessAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**accessCapabilities**](AccessAPI.md#accesscapabilities) | **GET** /access/capabilities | What the requester may do with each node: read, edit, remove, hide, move, locations, create (which classes), translate (which languages).
[**accessCheck**](AccessAPI.md#accesscheck) | **GET** /access/check | Whether the requester holds module functions (content/create, shop/buy ...): yes, limited or no.


# **accessCapabilities**
```swift
    open class func accessCapabilities(nodeIds: [Int], ifNoneMatch: String? = nil, completion: @escaping (_ data: AccessCapabilities?, _ error: Error?) -> Void)
```

What the requester may do with each node: read, edit, remove, hide, move, locations, create (which classes), translate (which languages).

Optional: part of the feature set access; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeIds = [123] // [Int] | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// What the requester may do with each node: read, edit, remove, hide, move, locations, create (which classes), translate (which languages).
AccessAPI.accessCapabilities(nodeIds: nodeIds, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **nodeIds** | [**[Int]**](Int.md) |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AccessCapabilities**](AccessCapabilities.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accessCheck**
```swift
    open class func accessCheck(functions: [String], ifNoneMatch: String? = nil, completion: @escaping (_ data: AccessChecks?, _ error: Error?) -> Void)
```

Whether the requester holds module functions (content/create, shop/buy ...): yes, limited or no.

Optional: part of the feature set access; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let functions = ["inner_example"] // [String] | module/function pairs.
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Whether the requester holds module functions (content/create, shop/buy ...): yes, limited or no.
AccessAPI.accessCheck(functions: functions, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **functions** | [**[String]**](String.md) | module/function pairs. | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AccessChecks**](AccessChecks.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

