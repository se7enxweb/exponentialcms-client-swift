# CollaborationAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**collaborationGroups**](CollaborationAPI.md#collaborationgroups) | **GET** /collaboration/groups | The requester&#39;s collaboration groups, with their item and unread counts.
[**collaborationGroupsCreate**](CollaborationAPI.md#collaborationgroupscreate) | **POST** /collaboration/groups | Creates a group of the requester, as the collaboration page does.
[**collaborationGroupsDelete**](CollaborationAPI.md#collaborationgroupsdelete) | **DELETE** /collaboration/groups/{id} | Deletes a group of the requester and its subgroups; their items go to the main group, never away.
[**collaborationGroupsRename**](CollaborationAPI.md#collaborationgroupsrename) | **PATCH** /collaboration/groups/{id} | Renames a group of the requester; never the main group.
[**collaborationItem**](CollaborationAPI.md#collaborationitem) | **GET** /collaboration/items/{id} | One item with its participants and messages (by user id and name only). Reading it does not mark it read.
[**collaborationItems**](CollaborationAPI.md#collaborationitems) | **GET** /collaboration/items | The requester&#39;s collaboration items by group, state, role, type and read state, newest first.
[**collaborationItemsMarkRead**](CollaborationAPI.md#collaborationitemsmarkread) | **POST** /collaboration/items/{id}/read | Marks an item and its messages read for the requester, as opening it on the collaboration page does.
[**collaborationItemsMove**](CollaborationAPI.md#collaborationitemsmove) | **POST** /collaboration/items/{id}/group | Files an item the requester takes part in into one of the requester&#39;s groups.
[**collaborationMessagesAdd**](CollaborationAPI.md#collaborationmessagesadd) | **POST** /collaboration/items/{id}/messages | Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting.


# **collaborationGroups**
```swift
    open class func collaborationGroups(ifNoneMatch: String? = nil, completion: @escaping (_ data: CollaborationGroups?, _ error: Error?) -> Void)
```

The requester's collaboration groups, with their item and unread counts.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The requester's collaboration groups, with their item and unread counts.
CollaborationAPI.collaborationGroups(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**CollaborationGroups**](CollaborationGroups.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationGroupsCreate**
```swift
    open class func collaborationGroupsCreate(collaborationGroupsCreateRequest: CollaborationGroupsCreateRequest, completion: @escaping (_ data: CollaborationGroup?, _ error: Error?) -> Void)
```

Creates a group of the requester, as the collaboration page does.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let collaborationGroupsCreateRequest = collaborationGroupsCreate_request(title: "title_example", parentId: 123) // CollaborationGroupsCreateRequest | 

// Creates a group of the requester, as the collaboration page does.
CollaborationAPI.collaborationGroupsCreate(collaborationGroupsCreateRequest: collaborationGroupsCreateRequest) { (response, error) in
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
 **collaborationGroupsCreateRequest** | [**CollaborationGroupsCreateRequest**](CollaborationGroupsCreateRequest.md) |  | 

### Return type

[**CollaborationGroup**](CollaborationGroup.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationGroupsDelete**
```swift
    open class func collaborationGroupsDelete(id: Int, completion: @escaping (_ data: CollaborationGroupDeleted?, _ error: Error?) -> Void)
```

Deletes a group of the requester and its subgroups; their items go to the main group, never away.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 

// Deletes a group of the requester and its subgroups; their items go to the main group, never away.
CollaborationAPI.collaborationGroupsDelete(id: id) { (response, error) in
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

### Return type

[**CollaborationGroupDeleted**](CollaborationGroupDeleted.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationGroupsRename**
```swift
    open class func collaborationGroupsRename(id: Int, collaborationGroupsRenameRequest: CollaborationGroupsRenameRequest, completion: @escaping (_ data: CollaborationGroup?, _ error: Error?) -> Void)
```

Renames a group of the requester; never the main group.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let collaborationGroupsRenameRequest = collaborationGroupsRename_request(title: "title_example") // CollaborationGroupsRenameRequest | 

// Renames a group of the requester; never the main group.
CollaborationAPI.collaborationGroupsRename(id: id, collaborationGroupsRenameRequest: collaborationGroupsRenameRequest) { (response, error) in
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
 **collaborationGroupsRenameRequest** | [**CollaborationGroupsRenameRequest**](CollaborationGroupsRenameRequest.md) |  | 

### Return type

[**CollaborationGroup**](CollaborationGroup.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationItem**
```swift
    open class func collaborationItem(id: Int, messageLimit: Int? = nil, messageOffset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: CollaborationItemDetail?, _ error: Error?) -> Void)
```

One item with its participants and messages (by user id and name only). Reading it does not mark it read.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let messageLimit = 987 // Int |  (optional) (default to 50)
let messageOffset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One item with its participants and messages (by user id and name only). Reading it does not mark it read.
CollaborationAPI.collaborationItem(id: id, messageLimit: messageLimit, messageOffset: messageOffset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **messageLimit** | **Int** |  | [optional] [default to 50]
 **messageOffset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CollaborationItemDetail**](CollaborationItemDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationItems**
```swift
    open class func collaborationItems(groupId: Int? = nil, status: Status_collaborationItems? = nil, role: Role_collaborationItems? = nil, type: String? = nil, read: Read_collaborationItems? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: CollaborationItems?, _ error: Error?) -> Void)
```

The requester's collaboration items by group, state, role, type and read state, newest first.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let groupId = 987 // Int | 0: every group. (optional) (default to 0)
let status = "status_example" // String |  (optional) (default to .all)
let role = "role_example" // String |  (optional) (default to .all)
let type = "type_example" // String | A collaboration type (ezapprove ...). (optional)
let read = "read_example" // String |  (optional) (default to .all)
let limit = 987 // Int |  (optional) (default to 20)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The requester's collaboration items by group, state, role, type and read state, newest first.
CollaborationAPI.collaborationItems(groupId: groupId, status: status, role: role, type: type, read: read, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **groupId** | **Int** | 0: every group. | [optional] [default to 0]
 **status** | **String** |  | [optional] [default to .all]
 **role** | **String** |  | [optional] [default to .all]
 **type** | **String** | A collaboration type (ezapprove ...). | [optional] 
 **read** | **String** |  | [optional] [default to .all]
 **limit** | **Int** |  | [optional] [default to 20]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CollaborationItems**](CollaborationItems.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationItemsMarkRead**
```swift
    open class func collaborationItemsMarkRead(id: Int, completion: @escaping (_ data: CollaborationItem?, _ error: Error?) -> Void)
```

Marks an item and its messages read for the requester, as opening it on the collaboration page does.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 

// Marks an item and its messages read for the requester, as opening it on the collaboration page does.
CollaborationAPI.collaborationItemsMarkRead(id: id) { (response, error) in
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

### Return type

[**CollaborationItem**](CollaborationItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationItemsMove**
```swift
    open class func collaborationItemsMove(id: Int, collaborationItemsMoveRequest: CollaborationItemsMoveRequest, completion: @escaping (_ data: CollaborationItem?, _ error: Error?) -> Void)
```

Files an item the requester takes part in into one of the requester's groups.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let collaborationItemsMoveRequest = collaborationItemsMove_request(groupId: 123) // CollaborationItemsMoveRequest | 

// Files an item the requester takes part in into one of the requester's groups.
CollaborationAPI.collaborationItemsMove(id: id, collaborationItemsMoveRequest: collaborationItemsMoveRequest) { (response, error) in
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
 **collaborationItemsMoveRequest** | [**CollaborationItemsMoveRequest**](CollaborationItemsMoveRequest.md) |  | 

### Return type

[**CollaborationItem**](CollaborationItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **collaborationMessagesAdd**
```swift
    open class func collaborationMessagesAdd(id: Int, collaborationMessagesAddRequest: CollaborationMessagesAddRequest, completion: @escaping (_ data: CollaborationMessage?, _ error: Error?) -> Void)
```

Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting.

Optional: part of the feature set collaboration; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let collaborationMessagesAddRequest = collaborationMessagesAdd_request(text: "text_example") // CollaborationMessagesAddRequest | 

// Adds a message to an item, as the comment of the approval page does: only while the item is open or waiting.
CollaborationAPI.collaborationMessagesAdd(id: id, collaborationMessagesAddRequest: collaborationMessagesAddRequest) { (response, error) in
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
 **collaborationMessagesAddRequest** | [**CollaborationMessagesAddRequest**](CollaborationMessagesAddRequest.md) |  | 

### Return type

[**CollaborationMessage**](CollaborationMessage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

