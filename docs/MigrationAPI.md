# MigrationAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**migrationRun**](MigrationAPI.md#migrationrun) | **GET** /migration/runs/{id} | One run of migrations and the migrations it wrote (policy migration/read; null without it or when there is no such run).
[**migrationRuns**](MigrationAPI.md#migrationruns) | **GET** /migration/runs | The latest runs of migrations, newest first (policy migration/read).
[**migrationStatus**](MigrationAPI.md#migrationstatus) | **GET** /migration/status | The state of the migrations of the installation (policy migration/read; null without it).
[**migrations**](MigrationAPI.md#migrations) | **GET** /migration | The migrations found for the environment, the upgrade steps of the kernel first, with their state (policy migration/read).


# **migrationRun**
```swift
    open class func migrationRun(id: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: MigrationRun?, _ error: Error?) -> Void)
```

One run of migrations and the migrations it wrote (policy migration/read; null without it or when there is no such run).

Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = "id_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One run of migrations and the migrations it wrote (policy migration/read; null without it or when there is no such run).
MigrationAPI.migrationRun(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**MigrationRun**](MigrationRun.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **migrationRuns**
```swift
    open class func migrationRuns(limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: [MigrationRun]?, _ error: Error?) -> Void)
```

The latest runs of migrations, newest first (policy migration/read).

Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let limit = 987 // Int | At most this many (1 to 100). (optional) (default to 20)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The latest runs of migrations, newest first (policy migration/read).
MigrationAPI.migrationRuns(limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **limit** | **Int** | At most this many (1 to 100). | [optional] [default to 20]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**[MigrationRun]**](MigrationRun.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **migrationStatus**
```swift
    open class func migrationStatus(ifNoneMatch: String? = nil, completion: @escaping (_ data: MigrationStatus?, _ error: Error?) -> Void)
```

The state of the migrations of the installation (policy migration/read; null without it).

Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The state of the migrations of the installation (policy migration/read; null without it).
MigrationAPI.migrationStatus(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**MigrationStatus**](MigrationStatus.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **migrations**
```swift
    open class func migrations(state: String? = nil, source: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: [Migration]?, _ error: Error?) -> Void)
```

The migrations found for the environment, the upgrade steps of the kernel first, with their state (policy migration/read).

Optional: part of the feature set migration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let state = "state_example" // String | Only those in this state: done, pending, not-needed, failed, unknown. (optional)
let source = "source_example" // String | Only those of this source: kernel, site, or an extension. (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The migrations found for the environment, the upgrade steps of the kernel first, with their state (policy migration/read).
MigrationAPI.migrations(state: state, source: source, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **state** | **String** | Only those in this state: done, pending, not-needed, failed, unknown. | [optional] 
 **source** | **String** | Only those of this source: kernel, site, or an extension. | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**[Migration]**](Migration.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

