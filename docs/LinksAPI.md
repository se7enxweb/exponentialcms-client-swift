# LinksAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**linksGet**](LinksAPI.md#linksget) | **GET** /links/{id} | One link and the content that uses it.
[**linksList**](LinksAPI.md#linkslist) | **GET** /links | The external links of published content, by state and text.
[**linksSetValid**](LinksAPI.md#linkssetvalid) | **PATCH** /links/{id} | Marks a link valid or invalid, as \&quot;Set valid\&quot; and \&quot;Set invalid\&quot; of the URL management do.


# **linksGet**
```swift
    open class func linksGet(id: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: LinksDetail?, _ error: Error?) -> Void)
```

One link and the content that uses it.

Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One link and the content that uses it.
LinksAPI.linksGet(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**LinksDetail**](LinksDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **linksList**
```swift
    open class func linksList(valid: Bool? = nil, checked: Checked_linksList? = nil, q: String? = nil, sort: Sort_linksList? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: LinksList?, _ error: Error?) -> Void)
```

The external links of published content, by state and text.

Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let valid = true // Bool | true: only valid links; false: only broken ones. (optional)
let checked = "checked_example" // String | never: links the link check has not seen yet. (optional)
let q = "q_example" // String | Text the address contains (any case). (optional)
let sort = "sort_example" // String |  (optional) (default to .address)
let limit = 987 // Int |  (optional) (default to 50)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The external links of published content, by state and text.
LinksAPI.linksList(valid: valid, checked: checked, q: q, sort: sort, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **valid** | **Bool** | true: only valid links; false: only broken ones. | [optional] 
 **checked** | **String** | never: links the link check has not seen yet. | [optional] 
 **q** | **String** | Text the address contains (any case). | [optional] 
 **sort** | **String** |  | [optional] [default to .address]
 **limit** | **Int** |  | [optional] [default to 50]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**LinksList**](LinksList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **linksSetValid**
```swift
    open class func linksSetValid(id: Int, linksSetValidRequest: LinksSetValidRequest, completion: @escaping (_ data: LinksLink?, _ error: Error?) -> Void)
```

Marks a link valid or invalid, as \"Set valid\" and \"Set invalid\" of the URL management do.

Optional: part of the feature set links; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let linksSetValidRequest = linksSetValid_request(valid: false) // LinksSetValidRequest | 

// Marks a link valid or invalid, as \"Set valid\" and \"Set invalid\" of the URL management do.
LinksAPI.linksSetValid(id: id, linksSetValidRequest: linksSetValidRequest) { (response, error) in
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
 **linksSetValidRequest** | [**LinksSetValidRequest**](LinksSetValidRequest.md) |  | 

### Return type

[**LinksLink**](LinksLink.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

