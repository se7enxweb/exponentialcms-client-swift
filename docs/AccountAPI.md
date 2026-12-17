# AccountAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**accountApiKeysCreate**](AccountAPI.md#accountapikeyscreate) | **POST** /account/api-keys | Make an API key for the user; its token is answered once. Not with an API key.
[**accountApiKeysList**](AccountAPI.md#accountapikeyslist) | **GET** /account/api-keys | The user&#39;s own API keys, what a new one may have.
[**accountApiKeysRevoke**](AccountAPI.md#accountapikeysrevoke) | **DELETE** /account/api-keys/{id} | Revoke one of the user&#39;s own API keys (also the one this request uses).
[**accountAvatarDelete**](AccountAPI.md#accountavatardelete) | **DELETE** /account/avatar | Remove the picture; published as a new version.
[**accountAvatarSet**](AccountAPI.md#accountavatarset) | **PUT** /account/avatar | A new picture (JPEG, PNG, GIF or WebP, base64) in the image field AvatarField; published as a new version.
[**accountEmailChange**](AccountAPI.md#accountemailchange) | **POST** /account/email | A new e-mail address with the current password; it takes effect once confirmed from the new mailbox. Not with an API key, not for two-step accounts.
[**accountGdprDeletionCancel**](AccountAPI.md#accountgdprdeletioncancel) | **DELETE** /account/gdpr/deletion | Cancel the deletion request before it is due.
[**accountGdprDeletionRequest**](AccountAPI.md#accountgdprdeletionrequest) | **POST** /account/gdpr/deletion | Ask to delete the account, with the current password and the login typed again; carried out after the cooling-off period. Not with an API key, not for two-step accounts.
[**accountGdprDeletionStatus**](AccountAPI.md#accountgdprdeletionstatus) | **GET** /account/gdpr/deletion | Whether the user asked to delete the account, and when it is due.
[**accountGdprExport**](AccountAPI.md#accountgdprexport) | **GET** /account/gdpr/export | The account as exp:user:export writes it (login, e-mail, names, state, groups, last visit; never a password).
[**accountMe**](AccountAPI.md#accountme) | **GET** /account/me | The user the request acts as: login, e-mail, name, groups, how it signed in.
[**accountPasswordChange**](AccountAPI.md#accountpasswordchange) | **POST** /account/password | Change the password with the current one. Not for an account with two-step sign-in (web form only), not with an API key.
[**accountPreferencesGet**](AccountAPI.md#accountpreferencesget) | **GET** /account/preferences | The preferences of the user that the site opens to the API.
[**accountPreferencesSet**](AccountAPI.md#accountpreferencesset) | **PATCH** /account/preferences | Set one preference the site opens to the API.
[**accountProfileGet**](AccountAPI.md#accountprofileget) | **GET** /account/profile | The fields of the user&#39;s own object that the API may answer, which of them may be changed, the picture.
[**accountProfileUpdate**](AccountAPI.md#accountprofileupdate) | **PATCH** /account/profile | Change fields of the user&#39;s own object that the site opens (ProfileFieldList[]); published as a new version.
[**accountSessionsList**](AccountAPI.md#accountsessionslist) | **GET** /account/sessions | The user&#39;s signed-in sessions now, the current one first.
[**accountSessionsRevoke**](AccountAPI.md#accountsessionsrevoke) | **DELETE** /account/sessions/{id} | Ends one of the user&#39;s sessions.
[**accountSessionsRevokeOthers**](AccountAPI.md#accountsessionsrevokeothers) | **POST** /account/sessions/revoke-others | Ends every session of the user but the one of this request.


# **accountApiKeysCreate**
```swift
    open class func accountApiKeysCreate(accountApiKeysCreateRequest: AccountApiKeysCreateRequest, completion: @escaping (_ data: AccountNewApiKey?, _ error: Error?) -> Void)
```

Make an API key for the user; its token is answered once. Not with an API key.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let accountApiKeysCreateRequest = accountApiKeysCreate_request(name: "name_example", scopes: ["scopes_example"], days: 123, siteAccesses: ["siteAccesses_example"]) // AccountApiKeysCreateRequest | 

// Make an API key for the user; its token is answered once. Not with an API key.
AccountAPI.accountApiKeysCreate(accountApiKeysCreateRequest: accountApiKeysCreateRequest) { (response, error) in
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
 **accountApiKeysCreateRequest** | [**AccountApiKeysCreateRequest**](AccountApiKeysCreateRequest.md) |  | 

### Return type

[**AccountNewApiKey**](AccountNewApiKey.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountApiKeysList**
```swift
    open class func accountApiKeysList(ifNoneMatch: String? = nil, completion: @escaping (_ data: AccountApiKeys?, _ error: Error?) -> Void)
```

The user's own API keys, what a new one may have.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The user's own API keys, what a new one may have.
AccountAPI.accountApiKeysList(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**AccountApiKeys**](AccountApiKeys.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountApiKeysRevoke**
```swift
    open class func accountApiKeysRevoke(id: Int, completion: @escaping (_ data: AccountRevokedApiKey?, _ error: Error?) -> Void)
```

Revoke one of the user's own API keys (also the one this request uses).

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 

// Revoke one of the user's own API keys (also the one this request uses).
AccountAPI.accountApiKeysRevoke(id: id) { (response, error) in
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

[**AccountRevokedApiKey**](AccountRevokedApiKey.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountAvatarDelete**
```swift
    open class func accountAvatarDelete(completion: @escaping (_ data: AccountProfile?, _ error: Error?) -> Void)
```

Remove the picture; published as a new version.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient


// Remove the picture; published as a new version.
AccountAPI.accountAvatarDelete() { (response, error) in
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
This endpoint does not need any parameter.

### Return type

[**AccountProfile**](AccountProfile.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountAvatarSet**
```swift
    open class func accountAvatarSet(accountAvatarSetRequest: AccountAvatarSetRequest, completion: @escaping (_ data: AccountProfile?, _ error: Error?) -> Void)
```

A new picture (JPEG, PNG, GIF or WebP, base64) in the image field AvatarField; published as a new version.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let accountAvatarSetRequest = accountAvatarSet_request(name: "name_example", data: "data_example", alternativeText: "alternativeText_example") // AccountAvatarSetRequest | 

// A new picture (JPEG, PNG, GIF or WebP, base64) in the image field AvatarField; published as a new version.
AccountAPI.accountAvatarSet(accountAvatarSetRequest: accountAvatarSetRequest) { (response, error) in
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
 **accountAvatarSetRequest** | [**AccountAvatarSetRequest**](AccountAvatarSetRequest.md) |  | 

### Return type

[**AccountProfile**](AccountProfile.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountEmailChange**
```swift
    open class func accountEmailChange(accountEmailChangeRequest: AccountEmailChangeRequest, completion: @escaping (_ data: AccountEmailChange?, _ error: Error?) -> Void)
```

A new e-mail address with the current password; it takes effect once confirmed from the new mailbox. Not with an API key, not for two-step accounts.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let accountEmailChangeRequest = accountEmailChange_request(currentPassword: "currentPassword_example", newEmail: "newEmail_example") // AccountEmailChangeRequest | 

// A new e-mail address with the current password; it takes effect once confirmed from the new mailbox. Not with an API key, not for two-step accounts.
AccountAPI.accountEmailChange(accountEmailChangeRequest: accountEmailChangeRequest) { (response, error) in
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
 **accountEmailChangeRequest** | [**AccountEmailChangeRequest**](AccountEmailChangeRequest.md) |  | 

### Return type

[**AccountEmailChange**](AccountEmailChange.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountGdprDeletionCancel**
```swift
    open class func accountGdprDeletionCancel(completion: @escaping (_ data: AccountDeletion?, _ error: Error?) -> Void)
```

Cancel the deletion request before it is due.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient


// Cancel the deletion request before it is due.
AccountAPI.accountGdprDeletionCancel() { (response, error) in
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
This endpoint does not need any parameter.

### Return type

[**AccountDeletion**](AccountDeletion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountGdprDeletionRequest**
```swift
    open class func accountGdprDeletionRequest(accountGdprDeletionRequestRequest: AccountGdprDeletionRequestRequest, completion: @escaping (_ data: AccountDeletion?, _ error: Error?) -> Void)
```

Ask to delete the account, with the current password and the login typed again; carried out after the cooling-off period. Not with an API key, not for two-step accounts.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let accountGdprDeletionRequestRequest = accountGdprDeletionRequest_request(currentPassword: "currentPassword_example", confirmLogin: "confirmLogin_example") // AccountGdprDeletionRequestRequest | 

// Ask to delete the account, with the current password and the login typed again; carried out after the cooling-off period. Not with an API key, not for two-step accounts.
AccountAPI.accountGdprDeletionRequest(accountGdprDeletionRequestRequest: accountGdprDeletionRequestRequest) { (response, error) in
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
 **accountGdprDeletionRequestRequest** | [**AccountGdprDeletionRequestRequest**](AccountGdprDeletionRequestRequest.md) |  | 

### Return type

[**AccountDeletion**](AccountDeletion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountGdprDeletionStatus**
```swift
    open class func accountGdprDeletionStatus(ifNoneMatch: String? = nil, completion: @escaping (_ data: AccountDeletion?, _ error: Error?) -> Void)
```

Whether the user asked to delete the account, and when it is due.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Whether the user asked to delete the account, and when it is due.
AccountAPI.accountGdprDeletionStatus(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**AccountDeletion**](AccountDeletion.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountGdprExport**
```swift
    open class func accountGdprExport(ifNoneMatch: String? = nil, completion: @escaping (_ data: AccountExport?, _ error: Error?) -> Void)
```

The account as exp:user:export writes it (login, e-mail, names, state, groups, last visit; never a password).

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The account as exp:user:export writes it (login, e-mail, names, state, groups, last visit; never a password).
AccountAPI.accountGdprExport(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**AccountExport**](AccountExport.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountMe**
```swift
    open class func accountMe(ifNoneMatch: String? = nil, completion: @escaping (_ data: AccountMe?, _ error: Error?) -> Void)
```

The user the request acts as: login, e-mail, name, groups, how it signed in.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The user the request acts as: login, e-mail, name, groups, how it signed in.
AccountAPI.accountMe(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**AccountMe**](AccountMe.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountPasswordChange**
```swift
    open class func accountPasswordChange(accountPasswordChangeRequest: AccountPasswordChangeRequest, completion: @escaping (_ data: AccountPasswordChanged?, _ error: Error?) -> Void)
```

Change the password with the current one. Not for an account with two-step sign-in (web form only), not with an API key.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let accountPasswordChangeRequest = accountPasswordChange_request(currentPassword: "currentPassword_example", newPassword: "newPassword_example") // AccountPasswordChangeRequest | 

// Change the password with the current one. Not for an account with two-step sign-in (web form only), not with an API key.
AccountAPI.accountPasswordChange(accountPasswordChangeRequest: accountPasswordChangeRequest) { (response, error) in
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
 **accountPasswordChangeRequest** | [**AccountPasswordChangeRequest**](AccountPasswordChangeRequest.md) |  | 

### Return type

[**AccountPasswordChanged**](AccountPasswordChanged.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountPreferencesGet**
```swift
    open class func accountPreferencesGet(ifNoneMatch: String? = nil, completion: @escaping (_ data: AccountPreferences?, _ error: Error?) -> Void)
```

The preferences of the user that the site opens to the API.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The preferences of the user that the site opens to the API.
AccountAPI.accountPreferencesGet(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**AccountPreferences**](AccountPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountPreferencesSet**
```swift
    open class func accountPreferencesSet(accountPreferencesSetRequest: AccountPreferencesSetRequest, completion: @escaping (_ data: AccountPreference?, _ error: Error?) -> Void)
```

Set one preference the site opens to the API.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let accountPreferencesSetRequest = accountPreferencesSet_request(name: "name_example", value: "value_example") // AccountPreferencesSetRequest | 

// Set one preference the site opens to the API.
AccountAPI.accountPreferencesSet(accountPreferencesSetRequest: accountPreferencesSetRequest) { (response, error) in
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
 **accountPreferencesSetRequest** | [**AccountPreferencesSetRequest**](AccountPreferencesSetRequest.md) |  | 

### Return type

[**AccountPreference**](AccountPreference.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountProfileGet**
```swift
    open class func accountProfileGet(ifNoneMatch: String? = nil, completion: @escaping (_ data: AccountProfile?, _ error: Error?) -> Void)
```

The fields of the user's own object that the API may answer, which of them may be changed, the picture.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The fields of the user's own object that the API may answer, which of them may be changed, the picture.
AccountAPI.accountProfileGet(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**AccountProfile**](AccountProfile.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountProfileUpdate**
```swift
    open class func accountProfileUpdate(accountProfileUpdateRequest: AccountProfileUpdateRequest, completion: @escaping (_ data: AccountProfile?, _ error: Error?) -> Void)
```

Change fields of the user's own object that the site opens (ProfileFieldList[]); published as a new version.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let accountProfileUpdateRequest = accountProfileUpdate_request(fields: [accountProfileUpdate_request_fields_inner(identifier: "identifier_example", value: "value_example")]) // AccountProfileUpdateRequest | 

// Change fields of the user's own object that the site opens (ProfileFieldList[]); published as a new version.
AccountAPI.accountProfileUpdate(accountProfileUpdateRequest: accountProfileUpdateRequest) { (response, error) in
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
 **accountProfileUpdateRequest** | [**AccountProfileUpdateRequest**](AccountProfileUpdateRequest.md) |  | 

### Return type

[**AccountProfile**](AccountProfile.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountSessionsList**
```swift
    open class func accountSessionsList(ifNoneMatch: String? = nil, completion: @escaping (_ data: AccountSessions?, _ error: Error?) -> Void)
```

The user's signed-in sessions now, the current one first.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The user's signed-in sessions now, the current one first.
AccountAPI.accountSessionsList(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**AccountSessions**](AccountSessions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountSessionsRevoke**
```swift
    open class func accountSessionsRevoke(id: Int, completion: @escaping (_ data: AccountRevokedSessions?, _ error: Error?) -> Void)
```

Ends one of the user's sessions.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 

// Ends one of the user's sessions.
AccountAPI.accountSessionsRevoke(id: id) { (response, error) in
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

[**AccountRevokedSessions**](AccountRevokedSessions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **accountSessionsRevokeOthers**
```swift
    open class func accountSessionsRevokeOthers(completion: @escaping (_ data: AccountRevokedSessions?, _ error: Error?) -> Void)
```

Ends every session of the user but the one of this request.

Optional: part of the feature set account; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient


// Ends every session of the user but the one of this request.
AccountAPI.accountSessionsRevokeOthers() { (response, error) in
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
This endpoint does not need any parameter.

### Return type

[**AccountRevokedSessions**](AccountRevokedSessions.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

