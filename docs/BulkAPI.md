# BulkAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**bulkContentJobTypes**](BulkAPI.md#bulkcontentjobtypes) | **GET** /bulk/content-job-types | The content job types the API may start, with their parameters.
[**bulkContentJobsCancel**](BulkAPI.md#bulkcontentjobscancel) | **POST** /bulk/content-jobs/{id}/cancel | Cancels a content job: a queued or failed one at once, a running one after its current batch.
[**bulkContentJobsDownload**](BulkAPI.md#bulkcontentjobsdownload) | **GET** /bulk/content-jobs/{id}/download | A short-lived signed address of the file of a finished export (contentexport), for its owner or content/jobs.
[**bulkContentJobsGet**](BulkAPI.md#bulkcontentjobsget) | **GET** /bulk/content-jobs/{id} | One content job with its progress and result.
[**bulkContentJobsList**](BulkAPI.md#bulkcontentjobslist) | **GET** /bulk/content-jobs | Content jobs, newest first: the requester&#39;s own, or everybody&#39;s with content/jobs.
[**bulkContentJobsStart**](BulkAPI.md#bulkcontentjobsstart) | **POST** /bulk/content-jobs | Plans a content job (dryRun: nodes, locks, nothing written) or creates it and starts its worker.


# **bulkContentJobTypes**
```swift
    open class func bulkContentJobTypes(ifNoneMatch: String? = nil, completion: @escaping (_ data: BulkContentJobTypes?, _ error: Error?) -> Void)
```

The content job types the API may start, with their parameters.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The content job types the API may start, with their parameters.
BulkAPI.bulkContentJobTypes(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**BulkContentJobTypes**](BulkContentJobTypes.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bulkContentJobsCancel**
```swift
    open class func bulkContentJobsCancel(id: String, completion: @escaping (_ data: BulkContentJob?, _ error: Error?) -> Void)
```

Cancels a content job: a queued or failed one at once, a running one after its current batch.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = "id_example" // String | 

// Cancels a content job: a queued or failed one at once, a running one after its current batch.
BulkAPI.bulkContentJobsCancel(id: id) { (response, error) in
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

### Return type

[**BulkContentJob**](BulkContentJob.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bulkContentJobsDownload**
```swift
    open class func bulkContentJobsDownload(id: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: BulkContentJobDownload?, _ error: Error?) -> Void)
```

A short-lived signed address of the file of a finished export (contentexport), for its owner or content/jobs.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = "id_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// A short-lived signed address of the file of a finished export (contentexport), for its owner or content/jobs.
BulkAPI.bulkContentJobsDownload(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**BulkContentJobDownload**](BulkContentJobDownload.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bulkContentJobsGet**
```swift
    open class func bulkContentJobsGet(id: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: BulkContentJob?, _ error: Error?) -> Void)
```

One content job with its progress and result.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = "id_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One content job with its progress and result.
BulkAPI.bulkContentJobsGet(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**BulkContentJob**](BulkContentJob.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bulkContentJobsList**
```swift
    open class func bulkContentJobsList(state: State_bulkContentJobsList? = nil, all: Bool? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: BulkContentJobPage?, _ error: Error?) -> Void)
```

Content jobs, newest first: the requester's own, or everybody's with content/jobs.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let state = "state_example" // String |  (optional) (default to .all)
let all = true // Bool | Everybody's jobs (content/jobs). (optional) (default to false)
let limit = 987 // Int |  (optional) (default to 20)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Content jobs, newest first: the requester's own, or everybody's with content/jobs.
BulkAPI.bulkContentJobsList(state: state, all: all, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **state** | **String** |  | [optional] [default to .all]
 **all** | **Bool** | Everybody&#39;s jobs (content/jobs). | [optional] [default to false]
 **limit** | **Int** |  | [optional] [default to 20]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**BulkContentJobPage**](BulkContentJobPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bulkContentJobsStart**
```swift
    open class func bulkContentJobsStart(bulkContentJobsStartRequest: BulkContentJobsStartRequest, completion: @escaping (_ data: BulkContentJobStart?, _ error: Error?) -> Void)
```

Plans a content job (dryRun: nodes, locks, nothing written) or creates it and starts its worker.

Optional: part of the feature set bulk; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let bulkContentJobsStartRequest = bulkContentJobsStart_request(type: "type_example", params: 123, dryRun: false) // BulkContentJobsStartRequest | 

// Plans a content job (dryRun: nodes, locks, nothing written) or creates it and starts its worker.
BulkAPI.bulkContentJobsStart(bulkContentJobsStartRequest: bulkContentJobsStartRequest) { (response, error) in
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
 **bulkContentJobsStartRequest** | [**BulkContentJobsStartRequest**](BulkContentJobsStartRequest.md) |  | 

### Return type

[**BulkContentJobStart**](BulkContentJobStart.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

