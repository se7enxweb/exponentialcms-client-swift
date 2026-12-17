# I18nAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**i18nCoverage**](I18nAPI.md#i18ncoverage) | **GET** /i18n/coverage | How many content items of a subtree are translated, per language.
[**i18nLanguages**](I18nAPI.md#i18nlanguages) | **GET** /i18n/languages | The languages of the siteaccess in fallback order, and every content language.
[**i18nStatus**](I18nAPI.md#i18nstatus) | **GET** /i18n/status/{contentId} | The translations of a content item: present, outdated against the main language, missing.


# **i18nCoverage**
```swift
    open class func i18nCoverage(subtree: Int? = nil, all: Bool? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: I18nCoverage?, _ error: Error?) -> Void)
```

How many content items of a subtree are translated, per language.

Optional: part of the feature set i18n; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let subtree = 987 // Int | A node id (default 2, the content root). (optional) (default to 2)
let all = true // Bool | Every content language, not only those of the siteaccess. (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// How many content items of a subtree are translated, per language.
I18nAPI.i18nCoverage(subtree: subtree, all: all, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **subtree** | **Int** | A node id (default 2, the content root). | [optional] [default to 2]
 **all** | **Bool** | Every content language, not only those of the siteaccess. | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**I18nCoverage**](I18nCoverage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **i18nLanguages**
```swift
    open class func i18nLanguages(ifNoneMatch: String? = nil, completion: @escaping (_ data: I18nLanguages?, _ error: Error?) -> Void)
```

The languages of the siteaccess in fallback order, and every content language.

Optional: part of the feature set i18n; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The languages of the siteaccess in fallback order, and every content language.
I18nAPI.i18nLanguages(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**I18nLanguages**](I18nLanguages.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **i18nStatus**
```swift
    open class func i18nStatus(contentId: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: I18nStatus?, _ error: Error?) -> Void)
```

The translations of a content item: present, outdated against the main language, missing.

Optional: part of the feature set i18n; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let contentId = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The translations of a content item: present, outdated against the main language, missing.
I18nAPI.i18nStatus(contentId: contentId, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **contentId** | **Int** |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**I18nStatus**](I18nStatus.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

