# FormsAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**formsDefinition**](FormsAPI.md#formsdefinition) | **GET** /forms/forms/{nodeId} | The fields of a form, its rules (anonymous, unique) and the JSON Schema of a submission.
[**formsSubmissions**](FormsAPI.md#formssubmissions) | **GET** /forms/forms/{nodeId}/submissions | The submissions of a form, newest first.
[**formsSubmit**](FormsAPI.md#formssubmit) | **POST** /forms/forms/{nodeId}/submissions | Submit a form as the form view does: its rules, the datatypes&#39; validation, the collector&#39;s mail.


# **formsDefinition**
```swift
    open class func formsDefinition(nodeId: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: FormsDefinition?, _ error: Error?) -> Void)
```

The fields of a form, its rules (anonymous, unique) and the JSON Schema of a submission.

Optional: part of the feature set forms; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The fields of a form, its rules (anonymous, unique) and the JSON Schema of a submission.
FormsAPI.formsDefinition(nodeId: nodeId, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**FormsDefinition**](FormsDefinition.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **formsSubmissions**
```swift
    open class func formsSubmissions(nodeId: Int, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: FormsSubmissions?, _ error: Error?) -> Void)
```

The submissions of a form, newest first.

Optional: part of the feature set forms; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let limit = 987 // Int |  (optional) (default to 25)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The submissions of a form, newest first.
FormsAPI.formsSubmissions(nodeId: nodeId, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**FormsSubmissions**](FormsSubmissions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **formsSubmit**
```swift
    open class func formsSubmit(nodeId: Int, formsSubmitRequest: FormsSubmitRequest, completion: @escaping (_ data: FormsSubmitted?, _ error: Error?) -> Void)
```

Submit a form as the form view does: its rules, the datatypes' validation, the collector's mail.

Optional: part of the feature set forms; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let formsSubmitRequest = formsSubmit_request(values: 123) // FormsSubmitRequest | 

// Submit a form as the form view does: its rules, the datatypes' validation, the collector's mail.
FormsAPI.formsSubmit(nodeId: nodeId, formsSubmitRequest: formsSubmitRequest) { (response, error) in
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
 **formsSubmitRequest** | [**FormsSubmitRequest**](FormsSubmitRequest.md) |  | 

### Return type

[**FormsSubmitted**](FormsSubmitted.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

