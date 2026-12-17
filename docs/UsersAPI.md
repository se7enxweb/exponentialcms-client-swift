# UsersAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**usersGet**](UsersAPI.md#usersget) | **GET** /users/{id} | One account: its state, sign-ins, groups, every role assignment with its limitation, and the profile fields the field rule lets through.
[**usersGroups**](UsersAPI.md#usersgroups) | **GET** /users/groups | The user groups below the users root, in tree order, with their members, subgroups and the roles assigned to each.
[**usersList**](UsersAPI.md#userslist) | **GET** /users | The user accounts as the page Check user accounts lists them: filter, search, order and paging; state, last sign-in, groups and roles.


# **usersGet**
```swift
    open class func usersGet(id: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: UsersUser?, _ error: Error?) -> Void)
```

One account: its state, sign-ins, groups, every role assignment with its limitation, and the profile fields the field rule lets through.

Optional: part of the feature set users; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One account: its state, sign-ins, groups, every role assignment with its limitation, and the profile fields the field rule lets through.
UsersAPI.usersGet(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**UsersUser**](UsersUser.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **usersGroups**
```swift
    open class func usersGroups(ifNoneMatch: String? = nil, completion: @escaping (_ data: UsersGroups?, _ error: Error?) -> Void)
```

The user groups below the users root, in tree order, with their members, subgroups and the roles assigned to each.

Optional: part of the feature set users; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The user groups below the users root, in tree order, with their members, subgroups and the roles assigned to each.
UsersAPI.usersGroups(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**UsersGroups**](UsersGroups.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **usersList**
```swift
    open class func usersList(filter: Filter_usersList? = nil, days: Int? = nil, groupNodeId: Int? = nil, q: String? = nil, sort: Sort_usersList? = nil, order: Order_usersList? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: UsersList?, _ error: Error?) -> Void)
```

The user accounts as the page Check user accounts lists them: filter, search, order and paging; state, last sign-in, groups and roles.

Optional: part of the feature set users; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let filter = "filter_example" // String | duplicate_email only with role/assign; inactive uses days. (optional) (default to .all)
let days = 987 // Int | inactive: not seen for this many days. (optional) (default to 180)
let groupNodeId = 987 // Int | Only accounts placed below this group node. (optional)
let q = "q_example" // String | Text the login or name contains (also the address with role/assign). (optional)
let sort = "sort_example" // String | email only with role/assign. (optional) (default to .name)
let order = "order_example" // String |  (optional) (default to .asc)
let limit = 987 // Int |  (optional) (default to 25)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The user accounts as the page Check user accounts lists them: filter, search, order and paging; state, last sign-in, groups and roles.
UsersAPI.usersList(filter: filter, days: days, groupNodeId: groupNodeId, q: q, sort: sort, order: order, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **filter** | **String** | duplicate_email only with role/assign; inactive uses days. | [optional] [default to .all]
 **days** | **Int** | inactive: not seen for this many days. | [optional] [default to 180]
 **groupNodeId** | **Int** | Only accounts placed below this group node. | [optional] 
 **q** | **String** | Text the login or name contains (also the address with role/assign). | [optional] 
 **sort** | **String** | email only with role/assign. | [optional] [default to .name]
 **order** | **String** |  | [optional] [default to .asc]
 **limit** | **Int** |  | [optional] [default to 25]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**UsersList**](UsersList.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

