# SitesAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**sitesConfig**](SitesAPI.md#sitesconfig) | **GET** /sites/sites/{name}/config | The reviewed settings of a siteaccess that ExposedSettingList[] opens.
[**sitesList**](SitesAPI.md#siteslist) | **GET** /sites/sites | The siteaccesses the requester may see.
[**sitesSite**](SitesAPI.md#sitessite) | **GET** /sites/sites/{name} | One siteaccess: languages, root node, design, address.


# **sitesConfig**
```swift
    open class func sitesConfig(name: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: SitesConfig?, _ error: Error?) -> Void)
```

The reviewed settings of a siteaccess that ExposedSettingList[] opens.

Optional: part of the feature set sites; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let name = "name_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The reviewed settings of a siteaccess that ExposedSettingList[] opens.
SitesAPI.sitesConfig(name: name, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **name** | **String** |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SitesConfig**](SitesConfig.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sitesList**
```swift
    open class func sitesList(ifNoneMatch: String? = nil, completion: @escaping (_ data: SitesSites?, _ error: Error?) -> Void)
```

The siteaccesses the requester may see.

Optional: part of the feature set sites; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The siteaccesses the requester may see.
SitesAPI.sitesList(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**SitesSites**](SitesSites.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sitesSite**
```swift
    open class func sitesSite(name: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: SitesSite?, _ error: Error?) -> Void)
```

One siteaccess: languages, root node, design, address.

Optional: part of the feature set sites; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let name = "name_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One siteaccess: languages, root node, design, address.
SitesAPI.sitesSite(name: name, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **name** | **String** |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**SitesSite**](SitesSite.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

