# ContentclassesAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**contentclassesDatatypes**](ContentclassesAPI.md#contentclassesdatatypes) | **GET** /contentclasses/datatypes | The datatypes a class attribute can have here (content.ini AvailableDataTypes[]), with what each supports and how often it is used.
[**contentclassesGet**](ContentclassesAPI.md#contentclassesget) | **GET** /contentclasses/{id} | One class with its patterns, default sort, translations, groups, a draft in the class editor and every attribute definition.
[**contentclassesGroups**](ContentclassesAPI.md#contentclassesgroups) | **GET** /contentclasses/groups | The class groups by name, with how many classes each has.
[**contentclassesList**](ContentclassesAPI.md#contentclasseslist) | **GET** /contentclasses | The defined content classes by name: ids, groups, object counts, whether the content API serves them.


# **contentclassesDatatypes**
```swift
    open class func contentclassesDatatypes(ifNoneMatch: String? = nil, completion: @escaping (_ data: ContentclassesDatatypes?, _ error: Error?) -> Void)
```

The datatypes a class attribute can have here (content.ini AvailableDataTypes[]), with what each supports and how often it is used.

Optional: part of the feature set contentclasses; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The datatypes a class attribute can have here (content.ini AvailableDataTypes[]), with what each supports and how often it is used.
ContentclassesAPI.contentclassesDatatypes(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**ContentclassesDatatypes**](ContentclassesDatatypes.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contentclassesGet**
```swift
    open class func contentclassesGet(id: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: ContentclassesClass?, _ error: Error?) -> Void)
```

One class with its patterns, default sort, translations, groups, a draft in the class editor and every attribute definition.

Optional: part of the feature set contentclasses; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One class with its patterns, default sort, translations, groups, a draft in the class editor and every attribute definition.
ContentclassesAPI.contentclassesGet(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**ContentclassesClass**](ContentclassesClass.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contentclassesGroups**
```swift
    open class func contentclassesGroups(ifNoneMatch: String? = nil, completion: @escaping (_ data: ContentclassesGroups?, _ error: Error?) -> Void)
```

The class groups by name, with how many classes each has.

Optional: part of the feature set contentclasses; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The class groups by name, with how many classes each has.
ContentclassesAPI.contentclassesGroups(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**ContentclassesGroups**](ContentclassesGroups.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **contentclassesList**
```swift
    open class func contentclassesList(groupId: Int? = nil, q: String? = nil, remoteId: String? = nil, container: Bool? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: ContentclassesList?, _ error: Error?) -> Void)
```

The defined content classes by name: ids, groups, object counts, whether the content API serves them.

Optional: part of the feature set contentclasses; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let groupId = 987 // Int | Only the classes of this group. (optional)
let q = "q_example" // String | Text the name or identifier contains. (optional)
let remoteId = "remoteId_example" // String | Only the class with this remote id. (optional)
let container = true // Bool | Only containers (true) or only the others (false). (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The defined content classes by name: ids, groups, object counts, whether the content API serves them.
ContentclassesAPI.contentclassesList(groupId: groupId, q: q, remoteId: remoteId, container: container, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **groupId** | **Int** | Only the classes of this group. | [optional] 
 **q** | **String** | Text the name or identifier contains. | [optional] 
 **remoteId** | **String** | Only the class with this remote id. | [optional] 
 **container** | **Bool** | Only containers (true) or only the others (false). | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ContentclassesList**](ContentclassesList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

