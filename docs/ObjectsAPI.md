# ObjectsAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**objectsRelations**](ObjectsAPI.md#objectsrelations) | **GET** /objects/relations/{objectId} | The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute).
[**objectsRelationsAdd**](ObjectsAPI.md#objectsrelationsadd) | **POST** /objects/relations/{objectId}/drafts/{version}/add | Relates objects to the requester&#39;s own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped.
[**objectsRelationsRemove**](ObjectsAPI.md#objectsrelationsremove) | **POST** /objects/relations/{objectId}/drafts/{version}/remove | Takes common relations off the requester&#39;s own draft, as Remove of the edit form&#39;s related objects; relations from the fields (embed, link, attribute) stay.
[**objectsSections**](ObjectsAPI.md#objectssections) | **GET** /objects/sections | The sections of the installation.
[**objectsSectionsAssign**](ObjectsAPI.md#objectssectionsassign) | **POST** /objects/sections/{sectionId}/assign | Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does.
[**objectsStates**](ObjectsAPI.md#objectsstates) | **GET** /objects/states/{objectId} | The object&#39;s state in each state group.
[**objectsStatesSet**](ObjectsAPI.md#objectsstatesset) | **PUT** /objects/states/{objectId} | Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign.
[**objectsTrash**](ObjectsAPI.md#objectstrash) | **GET** /objects/trash | The trash, newest first, by words in the name.
[**objectsTrashPurge**](ObjectsAPI.md#objectstrashpurge) | **POST** /objects/trash/purge | Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched.
[**objectsTrashRestore**](ObjectsAPI.md#objectstrashrestore) | **POST** /objects/trash/{objectId}/restore | Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does.


# **objectsRelations**
```swift
    open class func objectsRelations(objectId: Int, direction: Direction_objectsRelations? = nil, limit: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: ObjectsRelations?, _ error: Error?) -> Void)
```

The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute).

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let direction = "direction_example" // String |  (optional) (default to .both)
let limit = 987 // Int |  (optional) (default to 50)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The objects related to an object, outgoing and reverse, with the kind of relation (common, embed, link, attribute).
ObjectsAPI.objectsRelations(objectId: objectId, direction: direction, limit: limit, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **objectId** | **Int** |  | 
 **direction** | **String** |  | [optional] [default to .both]
 **limit** | **Int** |  | [optional] [default to 50]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ObjectsRelations**](ObjectsRelations.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsRelationsAdd**
```swift
    open class func objectsRelationsAdd(objectId: Int, version: Int, objectsRelationsAddRequest: ObjectsRelationsAddRequest, completion: @escaping (_ data: ObjectsDraftRelations?, _ error: Error?) -> Void)
```

Relates objects to the requester's own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let version = 987 // Int | 
let objectsRelationsAddRequest = objectsRelationsAdd_request(objectIds: [123]) // ObjectsRelationsAddRequest | 

// Relates objects to the requester's own draft (common relations), as Add related objects of the edit form; the object itself and relations it has already are skipped.
ObjectsAPI.objectsRelationsAdd(objectId: objectId, version: version, objectsRelationsAddRequest: objectsRelationsAddRequest) { (response, error) in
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
 **objectId** | **Int** |  | 
 **version** | **Int** |  | 
 **objectsRelationsAddRequest** | [**ObjectsRelationsAddRequest**](ObjectsRelationsAddRequest.md) |  | 

### Return type

[**ObjectsDraftRelations**](ObjectsDraftRelations.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsRelationsRemove**
```swift
    open class func objectsRelationsRemove(objectId: Int, version: Int, objectsRelationsRemoveRequest: ObjectsRelationsRemoveRequest, completion: @escaping (_ data: ObjectsDraftRelations?, _ error: Error?) -> Void)
```

Takes common relations off the requester's own draft, as Remove of the edit form's related objects; relations from the fields (embed, link, attribute) stay.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let version = 987 // Int | 
let objectsRelationsRemoveRequest = objectsRelationsRemove_request(objectIds: [123]) // ObjectsRelationsRemoveRequest | 

// Takes common relations off the requester's own draft, as Remove of the edit form's related objects; relations from the fields (embed, link, attribute) stay.
ObjectsAPI.objectsRelationsRemove(objectId: objectId, version: version, objectsRelationsRemoveRequest: objectsRelationsRemoveRequest) { (response, error) in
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
 **objectId** | **Int** |  | 
 **version** | **Int** |  | 
 **objectsRelationsRemoveRequest** | [**ObjectsRelationsRemoveRequest**](ObjectsRelationsRemoveRequest.md) |  | 

### Return type

[**ObjectsDraftRelations**](ObjectsDraftRelations.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsSections**
```swift
    open class func objectsSections(ifNoneMatch: String? = nil, completion: @escaping (_ data: ObjectsSections?, _ error: Error?) -> Void)
```

The sections of the installation.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The sections of the installation.
ObjectsAPI.objectsSections(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**ObjectsSections**](ObjectsSections.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsSectionsAssign**
```swift
    open class func objectsSectionsAssign(sectionId: Int, objectsSectionsAssignRequest: ObjectsSectionsAssignRequest, completion: @escaping (_ data: ObjectsSectionAssigned?, _ error: Error?) -> Void)
```

Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let sectionId = 987 // Int | 
let objectsSectionsAssignRequest = objectsSectionsAssign_request(nodeId: 123, scope: "scope_example") // ObjectsSectionsAssignRequest | 

// Gives a section to the object of a node and, by scope, the objects below it, as the page section/assign does.
ObjectsAPI.objectsSectionsAssign(sectionId: sectionId, objectsSectionsAssignRequest: objectsSectionsAssignRequest) { (response, error) in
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
 **sectionId** | **Int** |  | 
 **objectsSectionsAssignRequest** | [**ObjectsSectionsAssignRequest**](ObjectsSectionsAssignRequest.md) |  | 

### Return type

[**ObjectsSectionAssigned**](ObjectsSectionAssigned.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsStates**
```swift
    open class func objectsStates(objectId: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: ObjectsStates?, _ error: Error?) -> Void)
```

The object's state in each state group.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The object's state in each state group.
ObjectsAPI.objectsStates(objectId: objectId, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **objectId** | **Int** |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ObjectsStates**](ObjectsStates.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsStatesSet**
```swift
    open class func objectsStatesSet(objectId: Int, objectsStatesSetRequest: ObjectsStatesSetRequest, completion: @escaping (_ data: ObjectsStatesSet?, _ error: Error?) -> Void)
```

Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let objectsStatesSetRequest = objectsStatesSet_request(states: ["states_example"]) // ObjectsStatesSetRequest | 

// Sets states of an object as the page state/assign does: group/state identifiers, one per group, each one the requester may assign.
ObjectsAPI.objectsStatesSet(objectId: objectId, objectsStatesSetRequest: objectsStatesSetRequest) { (response, error) in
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
 **objectId** | **Int** |  | 
 **objectsStatesSetRequest** | [**ObjectsStatesSetRequest**](ObjectsStatesSetRequest.md) |  | 

### Return type

[**ObjectsStatesSet**](ObjectsStatesSet.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsTrash**
```swift
    open class func objectsTrash(q: String? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: ObjectsTrash?, _ error: Error?) -> Void)
```

The trash, newest first, by words in the name.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let q = "q_example" // String |  (optional)
let limit = 987 // Int |  (optional) (default to 25)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The trash, newest first, by words in the name.
ObjectsAPI.objectsTrash(q: q, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **q** | **String** |  | [optional] 
 **limit** | **Int** |  | [optional] [default to 25]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**ObjectsTrash**](ObjectsTrash.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsTrashPurge**
```swift
    open class func objectsTrashPurge(objectsTrashPurgeRequest: ObjectsTrashPurgeRequest, completion: @escaping (_ data: ObjectsPurged?, _ error: Error?) -> Void)
```

Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectsTrashPurgeRequest = objectsTrashPurge_request(objectIds: [123]) // ObjectsTrashPurgeRequest | 

// Purges objects of the trash for good, as Remove on the trash page does; an id not in the trash is skipped, never touched.
ObjectsAPI.objectsTrashPurge(objectsTrashPurgeRequest: objectsTrashPurgeRequest) { (response, error) in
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
 **objectsTrashPurgeRequest** | [**ObjectsTrashPurgeRequest**](ObjectsTrashPurgeRequest.md) |  | 

### Return type

[**ObjectsPurged**](ObjectsPurged.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **objectsTrashRestore**
```swift
    open class func objectsTrashRestore(objectId: Int, objectsTrashRestoreRequest: ObjectsTrashRestoreRequest? = nil, completion: @escaping (_ data: ObjectsRestored?, _ error: Error?) -> Void)
```

Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does.

Optional: part of the feature set objects; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let objectsTrashRestoreRequest = objectsTrashRestore_request(parentNodeId: 123) // ObjectsTrashRestoreRequest |  (optional)

// Restores an object of the trash below its original parent, or below parentNodeId, as the page content/restore does.
ObjectsAPI.objectsTrashRestore(objectId: objectId, objectsTrashRestoreRequest: objectsTrashRestoreRequest) { (response, error) in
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
 **objectId** | **Int** |  | 
 **objectsTrashRestoreRequest** | [**ObjectsTrashRestoreRequest**](ObjectsTrashRestoreRequest.md) |  | [optional] 

### Return type

[**ObjectsRestored**](ObjectsRestored.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

