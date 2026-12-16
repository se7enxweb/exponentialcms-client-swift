# ContractAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getOpenApiDocument**](ContractAPI.md#getopenapidocument) | **GET** /openapi.json | This document (also at /api/openapi.json).
[**getVersion**](ContractAPI.md#getversion) | **GET** /version | The API version, the kernel version and the schema hashes.


# **getOpenApiDocument**
```swift
    open class func getOpenApiDocument(completion: @escaping (_ data: JSONValue?, _ error: Error?) -> Void)
```

This document (also at /api/openapi.json).

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient


// This document (also at /api/openapi.json).
ContractAPI.getOpenApiDocument() { (response, error) in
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
This endpoint does not need any parameter.

### Return type

**JSONValue**

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getVersion**
```swift
    open class func getVersion(completion: @escaping (_ data: Version?, _ error: Error?) -> Void)
```

The API version, the kernel version and the schema hashes.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient


// The API version, the kernel version and the schema hashes.
ContractAPI.getVersion() { (response, error) in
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
This endpoint does not need any parameter.

### Return type

[**Version**](Version.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

