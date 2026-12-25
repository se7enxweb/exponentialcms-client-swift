# RolesAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**rolesAssignments**](RolesAPI.md#rolesassignments) | **GET** /roles/{id}/assignments | The users and user groups a role is assigned to, with the limitation of each assignment, by name.
[**rolesGet**](RolesAPI.md#rolesget) | **GET** /roles/{id} | One role with its policies and their limitations.
[**rolesList**](RolesAPI.md#roleslist) | **GET** /roles | The roles, by name, with how many policies and assignments each has.


# **rolesAssignments**
```swift
    open class func rolesAssignments(id: Int, q: String? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: RolesAssignments?, _ error: Error?) -> Void)
```

The users and user groups a role is assigned to, with the limitation of each assignment, by name.

Optional: part of the feature set roles; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let q = "q_example" // String | Text the name of the user or group contains. (optional)
let limit = 987 // Int |  (optional) (default to 50)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The users and user groups a role is assigned to, with the limitation of each assignment, by name.
RolesAPI.rolesAssignments(id: id, q: q, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **q** | **String** | Text the name of the user or group contains. | [optional] 
 **limit** | **Int** |  | [optional] [default to 50]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**RolesAssignments**](RolesAssignments.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rolesGet**
```swift
    open class func rolesGet(id: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: RolesDetail?, _ error: Error?) -> Void)
```

One role with its policies and their limitations.

Optional: part of the feature set roles; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One role with its policies and their limitations.
RolesAPI.rolesGet(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**RolesDetail**](RolesDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rolesList**
```swift
    open class func rolesList(ifNoneMatch: String? = nil, completion: @escaping (_ data: RolesList?, _ error: Error?) -> Void)
```

The roles, by name, with how many policies and assignments each has.

Optional: part of the feature set roles; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The roles, by name, with how many policies and assignments each has.
RolesAPI.rolesList(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**RolesList**](RolesList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

