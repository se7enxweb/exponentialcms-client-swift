# EditorialAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**editorialApprovalApprove**](EditorialAPI.md#editorialapprovalapprove) | **POST** /editorial/approvals/{itemId}/approve | Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob).
[**editorialApprovalComment**](EditorialAPI.md#editorialapprovalcomment) | **POST** /editorial/approvals/{itemId}/comments | Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page).
[**editorialApprovalReject**](EditorialAPI.md#editorialapprovalreject) | **POST** /editorial/approvals/{itemId}/reject | Rejects a waiting approval as one of its approvers.
[**editorialCapabilities**](EditorialAPI.md#editorialcapabilities) | **GET** /editorial/capabilities | What a client needs to know before it edits: settings, upload limit, languages.
[**editorialContentCreate**](EditorialAPI.md#editorialcontentcreate) | **POST** /editorial/content | Creates content below a location (GraphQL createContent), a draft unless publish is true.
[**editorialDiff**](EditorialAPI.md#editorialdiff) | **GET** /editorial/objects/{objectId}/diff | The field-wise difference of two versions of an object.
[**editorialDraftsCreate**](EditorialAPI.md#editorialdraftscreate) | **POST** /editorial/objects/{objectId}/drafts | Creates a draft of an object, from the current or a given version, in a language.
[**editorialDraftsDiscard**](EditorialAPI.md#editorialdraftsdiscard) | **POST** /editorial/objects/{objectId}/versions/{version}/discard | Discards a draft the requester may remove.
[**editorialDraftsForm**](EditorialAPI.md#editorialdraftsform) | **GET** /editorial/objects/{objectId}/versions/{version}/form | What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session&#39;s form token. The form posts to content/edit.
[**editorialDraftsPublish**](EditorialAPI.md#editorialdraftspublish) | **POST** /editorial/objects/{objectId}/versions/{version}/publish | Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply).
[**editorialDraftsUpdate**](EditorialAPI.md#editorialdraftsupdate) | **PATCH** /editorial/objects/{objectId}/versions/{version} | Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft).
[**editorialEditing**](EditorialAPI.md#editorialediting) | **GET** /editorial/objects/{objectId}/editing | Who is editing an object: its drafts changed in the last hour, by version, language and author id.
[**editorialInbox**](EditorialAPI.md#editorialinbox) | **GET** /editorial/inbox | The collaboration inbox of the requester: approvals and other items, newest first.
[**editorialLocationAdd**](EditorialAPI.md#editoriallocationadd) | **POST** /editorial/objects/{objectId}/locations | Places content at one more location (GraphQL addLocation).
[**editorialLocationHide**](EditorialAPI.md#editoriallocationhide) | **POST** /editorial/locations/{nodeId}/hide | Hides a location and what is below it (GraphQL hideContent).
[**editorialLocationMove**](EditorialAPI.md#editoriallocationmove) | **POST** /editorial/locations/{nodeId}/move | Moves a location below another (GraphQL moveContent).
[**editorialLocationRemove**](EditorialAPI.md#editoriallocationremove) | **DELETE** /editorial/locations/{nodeId} | Removes a location, to the trash by default (GraphQL deleteContent).
[**editorialLocationReveal**](EditorialAPI.md#editoriallocationreveal) | **POST** /editorial/locations/{nodeId}/reveal | Reveals a hidden location (GraphQL revealContent).
[**editorialLockAcquire**](EditorialAPI.md#editoriallockacquire) | **POST** /editorial/objects/{objectId}/lock | Takes the edit lock of an object in a language, or extends one&#39;s own; 409 locked while another user holds it.
[**editorialLockForceRelease**](EditorialAPI.md#editoriallockforcerelease) | **POST** /editorial/objects/{objectId}/lock/force-release | Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store.
[**editorialLockGet**](EditorialAPI.md#editoriallockget) | **GET** /editorial/objects/{objectId}/lock | Who holds an object in a language for editing, since when and until when.
[**editorialLockRelease**](EditorialAPI.md#editoriallockrelease) | **POST** /editorial/objects/{objectId}/lock/release | Gives back one&#39;s own edit lock of an object in a language.
[**editorialMyDrafts**](EditorialAPI.md#editorialmydrafts) | **GET** /editorial/my-drafts | The drafts of the requester, newest first (content/draft).
[**editorialPreviewToken**](EditorialAPI.md#editorialpreviewtoken) | **POST** /editorial/objects/{objectId}/versions/{version}/preview-token | A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken).
[**editorialSchedule**](EditorialAPI.md#editorialschedule) | **GET** /editorial/objects/{objectId}/schedule | When an object is to be published and taken down, and whether its class can be scheduled.
[**editorialScheduleSet**](EditorialAPI.md#editorialscheduleset) | **POST** /editorial/objects/{objectId}/versions/{version}/schedule | Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked.
[**editorialTranslationAdd**](EditorialAPI.md#editorialtranslationadd) | **POST** /editorial/objects/{objectId}/translations/{language} | Adds a translation copied from the main language, with these fields (GraphQL translateContent).
[**editorialTranslationRemove**](EditorialAPI.md#editorialtranslationremove) | **DELETE** /editorial/objects/{objectId}/translations/{language} | Removes a translation (content/removetranslation); never the main or the last language.
[**editorialVersion**](EditorialAPI.md#editorialversion) | **GET** /editorial/objects/{objectId}/versions/{version} | One version of an object.
[**editorialVersions**](EditorialAPI.md#editorialversions) | **GET** /editorial/objects/{objectId}/versions | The versions of an object the requester may read, newest first.


# **editorialApprovalApprove**
```swift
    open class func editorialApprovalApprove(itemId: Int, editorialApprovalApproveRequest: EditorialApprovalApproveRequest? = nil, completion: @escaping (_ data: EditorialInboxItem?, _ error: Error?) -> Void)
```

Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let itemId = 987 // Int | 
let editorialApprovalApproveRequest = editorialApprovalApprove_request(comment: "comment_example") // EditorialApprovalApproveRequest |  (optional)

// Approves a waiting approval as one of its approvers; the approval workflow then publishes the version (workflow cronjob).
EditorialAPI.editorialApprovalApprove(itemId: itemId, editorialApprovalApproveRequest: editorialApprovalApproveRequest) { (response, error) in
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
 **itemId** | **Int** |  | 
 **editorialApprovalApproveRequest** | [**EditorialApprovalApproveRequest**](EditorialApprovalApproveRequest.md) |  | [optional] 

### Return type

[**EditorialInboxItem**](EditorialInboxItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialApprovalComment**
```swift
    open class func editorialApprovalComment(itemId: Int, editorialApprovalCommentRequest: EditorialApprovalCommentRequest, completion: @escaping (_ data: EditorialInboxItem?, _ error: Error?) -> Void)
```

Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let itemId = 987 // Int | 
let editorialApprovalCommentRequest = editorialApprovalComment_request(text: "text_example") // EditorialApprovalCommentRequest | 

// Adds a comment to a collaboration item the requester takes part in, while it is open or waiting (as the approval page).
EditorialAPI.editorialApprovalComment(itemId: itemId, editorialApprovalCommentRequest: editorialApprovalCommentRequest) { (response, error) in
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
 **itemId** | **Int** |  | 
 **editorialApprovalCommentRequest** | [**EditorialApprovalCommentRequest**](EditorialApprovalCommentRequest.md) |  | 

### Return type

[**EditorialInboxItem**](EditorialInboxItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialApprovalReject**
```swift
    open class func editorialApprovalReject(itemId: Int, editorialApprovalRejectRequest: EditorialApprovalRejectRequest? = nil, completion: @escaping (_ data: EditorialInboxItem?, _ error: Error?) -> Void)
```

Rejects a waiting approval as one of its approvers.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let itemId = 987 // Int | 
let editorialApprovalRejectRequest = editorialApprovalReject_request(comment: "comment_example") // EditorialApprovalRejectRequest |  (optional)

// Rejects a waiting approval as one of its approvers.
EditorialAPI.editorialApprovalReject(itemId: itemId, editorialApprovalRejectRequest: editorialApprovalRejectRequest) { (response, error) in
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
 **itemId** | **Int** |  | 
 **editorialApprovalRejectRequest** | [**EditorialApprovalRejectRequest**](EditorialApprovalRejectRequest.md) |  | [optional] 

### Return type

[**EditorialInboxItem**](EditorialInboxItem.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialCapabilities**
```swift
    open class func editorialCapabilities(ifNoneMatch: String? = nil, completion: @escaping (_ data: EditorialCapabilities?, _ error: Error?) -> Void)
```

What a client needs to know before it edits: settings, upload limit, languages.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// What a client needs to know before it edits: settings, upload limit, languages.
EditorialAPI.editorialCapabilities(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**EditorialCapabilities**](EditorialCapabilities.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialContentCreate**
```swift
    open class func editorialContentCreate(editorialContentCreateRequest: EditorialContentCreateRequest, completion: @escaping (_ data: EditorialContentResult?, _ error: Error?) -> Void)
```

Creates content below a location (GraphQL createContent), a draft unless publish is true.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let editorialContentCreateRequest = editorialContentCreate_request(parentNodeId: 123, classIdentifier: "classIdentifier_example", fields: [EditorialField(identifier: "identifier_example", value: "value_example", format: "format_example")], language: "language_example", remoteId: "remoteId_example", publish: false) // EditorialContentCreateRequest | 

// Creates content below a location (GraphQL createContent), a draft unless publish is true.
EditorialAPI.editorialContentCreate(editorialContentCreateRequest: editorialContentCreateRequest) { (response, error) in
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
 **editorialContentCreateRequest** | [**EditorialContentCreateRequest**](EditorialContentCreateRequest.md) |  | 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialDiff**
```swift
    open class func editorialDiff(objectId: Int, from: Int, to: Int? = nil, language: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: EditorialDiff?, _ error: Error?) -> Void)
```

The field-wise difference of two versions of an object.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let from = 987 // Int | 
let to = 987 // Int | Default: the current version. (optional)
let language = "language_example" // String | Default: the object's main language. (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The field-wise difference of two versions of an object.
EditorialAPI.editorialDiff(objectId: objectId, from: from, to: to, language: language, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **from** | **Int** |  | 
 **to** | **Int** | Default: the current version. | [optional] 
 **language** | **String** | Default: the object&#39;s main language. | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialDiff**](EditorialDiff.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialDraftsCreate**
```swift
    open class func editorialDraftsCreate(objectId: Int, ifMatch: String? = nil, editorialDraftsCreateRequest: EditorialDraftsCreateRequest? = nil, completion: @escaping (_ data: EditorialVersion?, _ error: Error?) -> Void)
```

Creates a draft of an object, from the current or a given version, in a language.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let ifMatch = "ifMatch_example" // String | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. (optional)
let editorialDraftsCreateRequest = editorialDraftsCreate_request(fromVersion: 123, language: "language_example") // EditorialDraftsCreateRequest |  (optional)

// Creates a draft of an object, from the current or a given version, in a language.
EditorialAPI.editorialDraftsCreate(objectId: objectId, ifMatch: ifMatch, editorialDraftsCreateRequest: editorialDraftsCreateRequest) { (response, error) in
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
 **ifMatch** | **String** | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. | [optional] 
 **editorialDraftsCreateRequest** | [**EditorialDraftsCreateRequest**](EditorialDraftsCreateRequest.md) |  | [optional] 

### Return type

[**EditorialVersion**](EditorialVersion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialDraftsDiscard**
```swift
    open class func editorialDraftsDiscard(objectId: Int, version: Int, completion: @escaping (_ data: EditorialVersion?, _ error: Error?) -> Void)
```

Discards a draft the requester may remove.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let version = 987 // Int | 

// Discards a draft the requester may remove.
EditorialAPI.editorialDraftsDiscard(objectId: objectId, version: version) { (response, error) in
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

### Return type

[**EditorialVersion**](EditorialVersion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialDraftsForm**
```swift
    open class func editorialDraftsForm(objectId: Int, version: Int, language: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: EditorialForm?, _ error: Error?) -> Void)
```

What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session's form token. The form posts to content/edit.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let version = 987 // Int | 
let language = "language_example" // String | Default: the draft's initial language. (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// What the edit form of a draft of the requester shows (content/edit/edit.tpl): the object, its class, the language, the fields with their datatype and stored value, and the session's form token. The form posts to content/edit.
EditorialAPI.editorialDraftsForm(objectId: objectId, version: version, language: language, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **language** | **String** | Default: the draft&#39;s initial language. | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialForm**](EditorialForm.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialDraftsPublish**
```swift
    open class func editorialDraftsPublish(objectId: Int, version: Int, ifMatch: String? = nil, editorialDraftsPublishRequest: EditorialDraftsPublishRequest? = nil, completion: @escaping (_ data: EditorialScheduleResult?, _ error: Error?) -> Void)
```

Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply).

Optimistic concurrency: with expectedVersion, 409 conflict when another version than that one is published now; with If-Match (the ETag of the draft), 412 conflict when the draft changed since it was read. Nothing is published then. Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let version = 987 // Int | 
let ifMatch = "ifMatch_example" // String | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. (optional)
let editorialDraftsPublishRequest = editorialDraftsPublish_request(expectedVersion: 123) // EditorialDraftsPublishRequest |  (optional)

// Publishes a draft of the requester through content/publish (its workflows, an approval or a wait-until-date event, apply).
EditorialAPI.editorialDraftsPublish(objectId: objectId, version: version, ifMatch: ifMatch, editorialDraftsPublishRequest: editorialDraftsPublishRequest) { (response, error) in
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
 **ifMatch** | **String** | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. | [optional] 
 **editorialDraftsPublishRequest** | [**EditorialDraftsPublishRequest**](EditorialDraftsPublishRequest.md) |  | [optional] 

### Return type

[**EditorialScheduleResult**](EditorialScheduleResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialDraftsUpdate**
```swift
    open class func editorialDraftsUpdate(objectId: Int, version: Int, editorialDraftsUpdateRequest: EditorialDraftsUpdateRequest, ifMatch: String? = nil, completion: @escaping (_ data: EditorialVersion?, _ error: Error?) -> Void)
```

Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft).

The fields take the encoding of editorial.content.create (EditorialField). The rules are content/edit: the author of the draft who may edit the object in the language. With If-Match (the ETag of editorial.version, editorial.drafts.create or an earlier update): 412 conflict when the draft changed since; nothing is written. The answer carries the new ETag. Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let version = 987 // Int | 
let editorialDraftsUpdateRequest = editorialDraftsUpdate_request(fields: [EditorialField(identifier: "identifier_example", value: "value_example", format: "format_example")], language: "language_example") // EditorialDraftsUpdateRequest | 
let ifMatch = "ifMatch_example" // String | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. (optional)

// Writes field values into a draft of the requester, the same version (no new one); the fields not given keep their value (GraphQL updateDraft).
EditorialAPI.editorialDraftsUpdate(objectId: objectId, version: version, editorialDraftsUpdateRequest: editorialDraftsUpdateRequest, ifMatch: ifMatch) { (response, error) in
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
 **editorialDraftsUpdateRequest** | [**EditorialDraftsUpdateRequest**](EditorialDraftsUpdateRequest.md) |  | 
 **ifMatch** | **String** | The ETag of what the change is about, as the client read it: 412 conflict when it changed since. Without it the change is not checked. | [optional] 

### Return type

[**EditorialVersion**](EditorialVersion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialEditing**
```swift
    open class func editorialEditing(objectId: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: EditorialEditing?, _ error: Error?) -> Void)
```

Who is editing an object: its drafts changed in the last hour, by version, language and author id.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Who is editing an object: its drafts changed in the last hour, by version, language and author id.
EditorialAPI.editorialEditing(objectId: objectId, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**EditorialEditing**](EditorialEditing.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialInbox**
```swift
    open class func editorialInbox(status: Status_editorialInbox? = nil, role: Role_editorialInbox? = nil, type: String? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: EditorialInbox?, _ error: Error?) -> Void)
```

The collaboration inbox of the requester: approvals and other items, newest first.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let status = "status_example" // String |  (optional) (default to .all)
let role = "role_example" // String |  (optional) (default to .all)
let type = "type_example" // String | A collaboration type (ezapprove ...). (optional)
let limit = 987 // Int |  (optional) (default to 20)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The collaboration inbox of the requester: approvals and other items, newest first.
EditorialAPI.editorialInbox(status: status, role: role, type: type, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **status** | **String** |  | [optional] [default to .all]
 **role** | **String** |  | [optional] [default to .all]
 **type** | **String** | A collaboration type (ezapprove ...). | [optional] 
 **limit** | **Int** |  | [optional] [default to 20]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialInbox**](EditorialInbox.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLocationAdd**
```swift
    open class func editorialLocationAdd(objectId: Int, editorialLocationAddRequest: EditorialLocationAddRequest, completion: @escaping (_ data: EditorialContentResult?, _ error: Error?) -> Void)
```

Places content at one more location (GraphQL addLocation).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let editorialLocationAddRequest = editorialLocationAdd_request(parentNodeId: 123) // EditorialLocationAddRequest | 

// Places content at one more location (GraphQL addLocation).
EditorialAPI.editorialLocationAdd(objectId: objectId, editorialLocationAddRequest: editorialLocationAddRequest) { (response, error) in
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
 **editorialLocationAddRequest** | [**EditorialLocationAddRequest**](EditorialLocationAddRequest.md) |  | 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLocationHide**
```swift
    open class func editorialLocationHide(nodeId: Int, completion: @escaping (_ data: EditorialContentResult?, _ error: Error?) -> Void)
```

Hides a location and what is below it (GraphQL hideContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 

// Hides a location and what is below it (GraphQL hideContent).
EditorialAPI.editorialLocationHide(nodeId: nodeId) { (response, error) in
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
 **nodeId** | **Int** |  | 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLocationMove**
```swift
    open class func editorialLocationMove(nodeId: Int, editorialLocationMoveRequest: EditorialLocationMoveRequest, completion: @escaping (_ data: EditorialContentResult?, _ error: Error?) -> Void)
```

Moves a location below another (GraphQL moveContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let editorialLocationMoveRequest = editorialLocationMove_request(newParentNodeId: 123) // EditorialLocationMoveRequest | 

// Moves a location below another (GraphQL moveContent).
EditorialAPI.editorialLocationMove(nodeId: nodeId, editorialLocationMoveRequest: editorialLocationMoveRequest) { (response, error) in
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
 **nodeId** | **Int** |  | 
 **editorialLocationMoveRequest** | [**EditorialLocationMoveRequest**](EditorialLocationMoveRequest.md) |  | 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLocationRemove**
```swift
    open class func editorialLocationRemove(nodeId: Int, editorialLocationRemoveRequest: EditorialLocationRemoveRequest? = nil, completion: @escaping (_ data: EditorialContentResult?, _ error: Error?) -> Void)
```

Removes a location, to the trash by default (GraphQL deleteContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let editorialLocationRemoveRequest = editorialLocationRemove_request(moveToTrash: false) // EditorialLocationRemoveRequest |  (optional)

// Removes a location, to the trash by default (GraphQL deleteContent).
EditorialAPI.editorialLocationRemove(nodeId: nodeId, editorialLocationRemoveRequest: editorialLocationRemoveRequest) { (response, error) in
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
 **nodeId** | **Int** |  | 
 **editorialLocationRemoveRequest** | [**EditorialLocationRemoveRequest**](EditorialLocationRemoveRequest.md) |  | [optional] 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLocationReveal**
```swift
    open class func editorialLocationReveal(nodeId: Int, completion: @escaping (_ data: EditorialContentResult?, _ error: Error?) -> Void)
```

Reveals a hidden location (GraphQL revealContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 

// Reveals a hidden location (GraphQL revealContent).
EditorialAPI.editorialLocationReveal(nodeId: nodeId) { (response, error) in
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
 **nodeId** | **Int** |  | 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLockAcquire**
```swift
    open class func editorialLockAcquire(objectId: Int, editorialLockAcquireRequest: EditorialLockAcquireRequest? = nil, completion: @escaping (_ data: EditorialLock?, _ error: Error?) -> Void)
```

Takes the edit lock of an object in a language, or extends one's own; 409 locked while another user holds it.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let editorialLockAcquireRequest = editorialLockAcquire_request(language: "language_example") // EditorialLockAcquireRequest |  (optional)

// Takes the edit lock of an object in a language, or extends one's own; 409 locked while another user holds it.
EditorialAPI.editorialLockAcquire(objectId: objectId, editorialLockAcquireRequest: editorialLockAcquireRequest) { (response, error) in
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
 **editorialLockAcquireRequest** | [**EditorialLockAcquireRequest**](EditorialLockAcquireRequest.md) |  | [optional] 

### Return type

[**EditorialLock**](EditorialLock.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLockForceRelease**
```swift
    open class func editorialLockForceRelease(objectId: Int, editorialLockForceReleaseRequest: EditorialLockForceReleaseRequest? = nil, completion: @escaping (_ data: EditorialLock?, _ error: Error?) -> Void)
```

Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let editorialLockForceReleaseRequest = editorialLockForceRelease_request(language: "language_example") // EditorialLockForceReleaseRequest |  (optional)

// Breaks the edit lock of another user (content/unlock); the break is audited and its holder told at the next store.
EditorialAPI.editorialLockForceRelease(objectId: objectId, editorialLockForceReleaseRequest: editorialLockForceReleaseRequest) { (response, error) in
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
 **editorialLockForceReleaseRequest** | [**EditorialLockForceReleaseRequest**](EditorialLockForceReleaseRequest.md) |  | [optional] 

### Return type

[**EditorialLock**](EditorialLock.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLockGet**
```swift
    open class func editorialLockGet(objectId: Int, language: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: EditorialLock?, _ error: Error?) -> Void)
```

Who holds an object in a language for editing, since when and until when.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let language = "language_example" // String | Default: the object's main language. (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Who holds an object in a language for editing, since when and until when.
EditorialAPI.editorialLockGet(objectId: objectId, language: language, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **language** | **String** | Default: the object&#39;s main language. | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialLock**](EditorialLock.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialLockRelease**
```swift
    open class func editorialLockRelease(objectId: Int, editorialLockForceReleaseRequest: EditorialLockForceReleaseRequest? = nil, completion: @escaping (_ data: EditorialLock?, _ error: Error?) -> Void)
```

Gives back one's own edit lock of an object in a language.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let editorialLockForceReleaseRequest = editorialLockForceRelease_request(language: "language_example") // EditorialLockForceReleaseRequest |  (optional)

// Gives back one's own edit lock of an object in a language.
EditorialAPI.editorialLockRelease(objectId: objectId, editorialLockForceReleaseRequest: editorialLockForceReleaseRequest) { (response, error) in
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
 **editorialLockForceReleaseRequest** | [**EditorialLockForceReleaseRequest**](EditorialLockForceReleaseRequest.md) |  | [optional] 

### Return type

[**EditorialLock**](EditorialLock.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialMyDrafts**
```swift
    open class func editorialMyDrafts(limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: EditorialMyDraftPage?, _ error: Error?) -> Void)
```

The drafts of the requester, newest first (content/draft).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let limit = 987 // Int |  (optional) (default to 20)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The drafts of the requester, newest first (content/draft).
EditorialAPI.editorialMyDrafts(limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **limit** | **Int** |  | [optional] [default to 20]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialMyDraftPage**](EditorialMyDraftPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialPreviewToken**
```swift
    open class func editorialPreviewToken(objectId: Int, version: Int, editorialPreviewTokenRequest: EditorialPreviewTokenRequest? = nil, completion: @escaping (_ data: EditorialPreviewToken?, _ error: Error?) -> Void)
```

A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let version = 987 // Int | 
let editorialPreviewTokenRequest = editorialPreviewToken_request(language: "language_example", ttl: 123) // EditorialPreviewTokenRequest |  (optional)

// A short-lived token to read a version with preview(token:) (GraphQL createPreviewToken).
EditorialAPI.editorialPreviewToken(objectId: objectId, version: version, editorialPreviewTokenRequest: editorialPreviewTokenRequest) { (response, error) in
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
 **editorialPreviewTokenRequest** | [**EditorialPreviewTokenRequest**](EditorialPreviewTokenRequest.md) |  | [optional] 

### Return type

[**EditorialPreviewToken**](EditorialPreviewToken.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialSchedule**
```swift
    open class func editorialSchedule(objectId: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: EditorialSchedule?, _ error: Error?) -> Void)
```

When an object is to be published and taken down, and whether its class can be scheduled.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// When an object is to be published and taken down, and whether its class can be scheduled.
EditorialAPI.editorialSchedule(objectId: objectId, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**EditorialSchedule**](EditorialSchedule.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialScheduleSet**
```swift
    open class func editorialScheduleSet(objectId: Int, version: Int, editorialScheduleSetRequest: EditorialScheduleSetRequest? = nil, completion: @escaping (_ data: EditorialScheduleResult?, _ error: Error?) -> Void)
```

Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let version = 987 // Int | 
let editorialScheduleSetRequest = editorialScheduleSet_request(publishAt: Date(), takeDownAt: Date(), publish: false) // EditorialScheduleSetRequest |  (optional)

// Writes the publish and take-down dates into a draft of the requester, and publishes it to wait for the date when asked.
EditorialAPI.editorialScheduleSet(objectId: objectId, version: version, editorialScheduleSetRequest: editorialScheduleSetRequest) { (response, error) in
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
 **editorialScheduleSetRequest** | [**EditorialScheduleSetRequest**](EditorialScheduleSetRequest.md) |  | [optional] 

### Return type

[**EditorialScheduleResult**](EditorialScheduleResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialTranslationAdd**
```swift
    open class func editorialTranslationAdd(objectId: Int, language: String, editorialTranslationAddRequest: EditorialTranslationAddRequest? = nil, completion: @escaping (_ data: EditorialContentResult?, _ error: Error?) -> Void)
```

Adds a translation copied from the main language, with these fields (GraphQL translateContent).

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let language = "language_example" // String | 
let editorialTranslationAddRequest = editorialTranslationAdd_request(fields: [EditorialField(identifier: "identifier_example", value: "value_example", format: "format_example")], publish: false) // EditorialTranslationAddRequest |  (optional)

// Adds a translation copied from the main language, with these fields (GraphQL translateContent).
EditorialAPI.editorialTranslationAdd(objectId: objectId, language: language, editorialTranslationAddRequest: editorialTranslationAddRequest) { (response, error) in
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
 **language** | **String** |  | 
 **editorialTranslationAddRequest** | [**EditorialTranslationAddRequest**](EditorialTranslationAddRequest.md) |  | [optional] 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialTranslationRemove**
```swift
    open class func editorialTranslationRemove(objectId: Int, language: String, completion: @escaping (_ data: EditorialContentResult?, _ error: Error?) -> Void)
```

Removes a translation (content/removetranslation); never the main or the last language.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let language = "language_example" // String | 

// Removes a translation (content/removetranslation); never the main or the last language.
EditorialAPI.editorialTranslationRemove(objectId: objectId, language: language) { (response, error) in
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
 **language** | **String** |  | 

### Return type

[**EditorialContentResult**](EditorialContentResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialVersion**
```swift
    open class func editorialVersion(objectId: Int, version: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: EditorialVersion?, _ error: Error?) -> Void)
```

One version of an object.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let version = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One version of an object.
EditorialAPI.editorialVersion(objectId: objectId, version: version, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialVersion**](EditorialVersion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **editorialVersions**
```swift
    open class func editorialVersions(objectId: Int, status: Status_editorialVersions? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: EditorialVersionPage?, _ error: Error?) -> Void)
```

The versions of an object the requester may read, newest first.

Optional: part of the feature set editorial; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let objectId = 987 // Int | 
let status = "status_example" // String |  (optional) (default to .all)
let limit = 987 // Int |  (optional) (default to 20)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The versions of an object the requester may read, newest first.
EditorialAPI.editorialVersions(objectId: objectId, status: status, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **status** | **String** |  | [optional] [default to .all]
 **limit** | **Int** |  | [optional] [default to 20]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**EditorialVersionPage**](EditorialVersionPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

