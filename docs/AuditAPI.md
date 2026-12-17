# AuditAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**auditChains**](AuditAPI.md#auditchains) | **GET** /audit/chains | The state of the hash chain of each channel the requester may read.
[**auditEvent**](AuditAPI.md#auditevent) | **GET** /audit/events/{id} | One audit event.
[**auditEvents**](AuditAPI.md#auditevents) | **GET** /audit/events | Audit events, newest first, with the filters of the audit console.


# **auditChains**
```swift
    open class func auditChains(ifNoneMatch: String? = nil, completion: @escaping (_ data: AuditChains?, _ error: Error?) -> Void)
```

The state of the hash chain of each channel the requester may read.

Optional: part of the feature set audit; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The state of the hash chain of each channel the requester may read.
AuditAPI.auditChains(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**AuditChains**](AuditChains.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **auditEvent**
```swift
    open class func auditEvent(id: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: AuditEvent?, _ error: Error?) -> Void)
```

One audit event.

Optional: part of the feature set audit; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = "id_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One audit event.
AuditAPI.auditEvent(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**AuditEvent**](AuditEvent.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **auditEvents**
```swift
    open class func auditEvents(channel: String? = nil, name: String? = nil, user: String? = nil, login: String? = nil, object: String? = nil, target: String? = nil, result: String? = nil, severity: String? = nil, request: String? = nil, from: String? = nil, to: String? = nil, q: String? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: AuditEvents?, _ error: Error?) -> Void)
```

Audit events, newest first, with the filters of the audit console.

Optional: part of the feature set audit; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let channel = "channel_example" // String |  (optional)
let name = "name_example" // String |  (optional)
let user = "user_example" // String |  (optional)
let login = "login_example" // String |  (optional)
let object = "object_example" // String |  (optional)
let target = "target_example" // String |  (optional)
let result = "result_example" // String |  (optional)
let severity = "severity_example" // String |  (optional)
let request = "request_example" // String |  (optional)
let from = "from_example" // String |  (optional)
let to = "to_example" // String |  (optional)
let q = "q_example" // String |  (optional)
let limit = 987 // Int |  (optional) (default to 50)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Audit events, newest first, with the filters of the audit console.
AuditAPI.auditEvents(channel: channel, name: name, user: user, login: login, object: object, target: target, result: result, severity: severity, request: request, from: from, to: to, q: q, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **channel** | **String** |  | [optional] 
 **name** | **String** |  | [optional] 
 **user** | **String** |  | [optional] 
 **login** | **String** |  | [optional] 
 **object** | **String** |  | [optional] 
 **target** | **String** |  | [optional] 
 **result** | **String** |  | [optional] 
 **severity** | **String** |  | [optional] 
 **request** | **String** |  | [optional] 
 **from** | **String** |  | [optional] 
 **to** | **String** |  | [optional] 
 **q** | **String** |  | [optional] 
 **limit** | **Int** |  | [optional] [default to 50]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**AuditEvents**](AuditEvents.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

