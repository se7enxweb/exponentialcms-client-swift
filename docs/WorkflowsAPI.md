# WorkflowsAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**workflowsGet**](WorkflowsAPI.md#workflowsget) | **GET** /workflows/definitions/{id} | One workflow with its events in order and the triggers that start it.
[**workflowsList**](WorkflowsAPI.md#workflowslist) | **GET** /workflows/definitions | The workflows, by name, with their groups and how many events each has.
[**workflowsProcess**](WorkflowsAPI.md#workflowsprocess) | **GET** /workflows/processes/{id} | One workflow process and what it waits for.
[**workflowsProcesses**](WorkflowsAPI.md#workflowsprocesses) | **GET** /workflows/processes | The workflow processes of a status (waiting, stopped or all), oldest first, with the overview of the process list.
[**workflowsProcessesCancel**](WorkflowsAPI.md#workflowsprocessescancel) | **POST** /workflows/processes/{id}/cancel | Cancels a process as the process list does: a pending version becomes a draft again, its approval leaves the inbox, nothing is published.
[**workflowsTriggers**](WorkflowsAPI.md#workflowstriggers) | **GET** /workflows/triggers | Every trigger: the operation, before or after it, in words, and the workflow it starts.


# **workflowsGet**
```swift
    open class func workflowsGet(id: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: WorkflowsDetail?, _ error: Error?) -> Void)
```

One workflow with its events in order and the triggers that start it.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One workflow with its events in order and the triggers that start it.
WorkflowsAPI.workflowsGet(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **id** | **Int** |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WorkflowsDetail**](WorkflowsDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **workflowsList**
```swift
    open class func workflowsList(groupId: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: WorkflowsList?, _ error: Error?) -> Void)
```

The workflows, by name, with their groups and how many events each has.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let groupId = 987 // Int | Only the workflows of this group. (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The workflows, by name, with their groups and how many events each has.
WorkflowsAPI.workflowsList(groupId: groupId, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **groupId** | **Int** | Only the workflows of this group. | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WorkflowsList**](WorkflowsList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **workflowsProcess**
```swift
    open class func workflowsProcess(id: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: WorkflowsProcess?, _ error: Error?) -> Void)
```

One workflow process and what it waits for.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One workflow process and what it waits for.
WorkflowsAPI.workflowsProcess(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **id** | **Int** |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WorkflowsProcess**](WorkflowsProcess.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **workflowsProcesses**
```swift
    open class func workflowsProcesses(status: Status_workflowsProcesses? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: WorkflowsProcesses?, _ error: Error?) -> Void)
```

The workflow processes of a status (waiting, stopped or all), oldest first, with the overview of the process list.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let status = "status_example" // String |  (optional) (default to .waiting)
let limit = 987 // Int |  (optional) (default to 25)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The workflow processes of a status (waiting, stopped or all), oldest first, with the overview of the process list.
WorkflowsAPI.workflowsProcesses(status: status, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **status** | **String** |  | [optional] [default to .waiting]
 **limit** | **Int** |  | [optional] [default to 25]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**WorkflowsProcesses**](WorkflowsProcesses.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **workflowsProcessesCancel**
```swift
    open class func workflowsProcessesCancel(id: Int, completion: @escaping (_ data: WorkflowsCancelled?, _ error: Error?) -> Void)
```

Cancels a process as the process list does: a pending version becomes a draft again, its approval leaves the inbox, nothing is published.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 

// Cancels a process as the process list does: a pending version becomes a draft again, its approval leaves the inbox, nothing is published.
WorkflowsAPI.workflowsProcessesCancel(id: id) { (response, error) in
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
 **id** | **Int** |  | 

### Return type

[**WorkflowsCancelled**](WorkflowsCancelled.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **workflowsTriggers**
```swift
    open class func workflowsTriggers(ifNoneMatch: String? = nil, completion: @escaping (_ data: WorkflowsTriggers?, _ error: Error?) -> Void)
```

Every trigger: the operation, before or after it, in words, and the workflow it starts.

Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Every trigger: the operation, before or after it, in words, and the workflow it starts.
WorkflowsAPI.workflowsTriggers(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**WorkflowsTriggers**](WorkflowsTriggers.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

