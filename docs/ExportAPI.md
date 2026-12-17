# ExportAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exportPdf**](ExportAPI.md#exportpdf) | **POST** /export/pdf | Plans a PDF of a node (dryRun: nothing written) or starts the job that draws it.
[**exportPdfDownload**](ExportAPI.md#exportpdfdownload) | **GET** /export/pdf/{id}/download | A short-lived signed address of the finished PDF, for the user who asked for it or content/jobs.
[**exportPdfJob**](ExportAPI.md#exportpdfjob) | **GET** /export/pdf/{id} | A PDF job: its state and progress.


# **exportPdf**
```swift
    open class func exportPdf(exportPdfRequest: ExportPdfRequest, completion: @escaping (_ data: ExportPdfStart?, _ error: Error?) -> Void)
```

Plans a PDF of a node (dryRun: nothing written) or starts the job that draws it.

Optional: part of the feature set export; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let exportPdfRequest = exportPdf_request(nodeId: 123, tree: false, classes: ["classes_example"], title: "title_example", dryRun: false) // ExportPdfRequest | 

// Plans a PDF of a node (dryRun: nothing written) or starts the job that draws it.
ExportAPI.exportPdf(exportPdfRequest: exportPdfRequest) { (response, error) in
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
 **exportPdfRequest** | [**ExportPdfRequest**](ExportPdfRequest.md) |  | 

### Return type

[**ExportPdfStart**](ExportPdfStart.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **exportPdfDownload**
```swift
    open class func exportPdfDownload(id: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: ExportPdfDownload?, _ error: Error?) -> Void)
```

A short-lived signed address of the finished PDF, for the user who asked for it or content/jobs.

Optional: part of the feature set export; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = "id_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// A short-lived signed address of the finished PDF, for the user who asked for it or content/jobs.
ExportAPI.exportPdfDownload(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**ExportPdfDownload**](ExportPdfDownload.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **exportPdfJob**
```swift
    open class func exportPdfJob(id: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: ExportPdfJob?, _ error: Error?) -> Void)
```

A PDF job: its state and progress.

Optional: part of the feature set export; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = "id_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// A PDF job: its state and progress.
ExportAPI.exportPdfJob(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**ExportPdfJob**](ExportPdfJob.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

