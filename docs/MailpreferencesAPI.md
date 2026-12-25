# MailpreferencesAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**mailpreferencesGet**](MailpreferencesAPI.md#mailpreferencesget) | **GET** /mailpreferences/preferences | The person&#39;s mail categories with their state and frequency.
[**mailpreferencesRequestLink**](MailpreferencesAPI.md#mailpreferencesrequestlink) | **POST** /mailpreferences/link | Sends a link to the preferences to an address; the answer is the same for every address.
[**mailpreferencesSet**](MailpreferencesAPI.md#mailpreferencesset) | **POST** /mailpreferences/preferences | Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail.
[**mailpreferencesUnsubscribeAll**](MailpreferencesAPI.md#mailpreferencesunsubscribeall) | **POST** /mailpreferences/unsubscribe | No optional mail any more: the master switch off and the address on the suppression list.


# **mailpreferencesGet**
```swift
    open class func mailpreferencesGet(token: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: MailpreferencesPreferences?, _ error: Error?) -> Void)
```

The person's mail categories with their state and frequency.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let token = "token_example" // String | The token of a link from a mail, for a person who is not signed in. (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The person's mail categories with their state and frequency.
MailpreferencesAPI.mailpreferencesGet(token: token, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **token** | **String** | The token of a link from a mail, for a person who is not signed in. | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**MailpreferencesPreferences**](MailpreferencesPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mailpreferencesRequestLink**
```swift
    open class func mailpreferencesRequestLink(mailpreferencesRequestLinkRequest: MailpreferencesRequestLinkRequest, completion: @escaping (_ data: MailpreferencesLink?, _ error: Error?) -> Void)
```

Sends a link to the preferences to an address; the answer is the same for every address.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let mailpreferencesRequestLinkRequest = mailpreferencesRequestLink_request(email: "email_example") // MailpreferencesRequestLinkRequest | 

// Sends a link to the preferences to an address; the answer is the same for every address.
MailpreferencesAPI.mailpreferencesRequestLink(mailpreferencesRequestLinkRequest: mailpreferencesRequestLinkRequest) { (response, error) in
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
 **mailpreferencesRequestLinkRequest** | [**MailpreferencesRequestLinkRequest**](MailpreferencesRequestLinkRequest.md) |  | 

### Return type

[**MailpreferencesLink**](MailpreferencesLink.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mailpreferencesSet**
```swift
    open class func mailpreferencesSet(mailpreferencesSetRequest: MailpreferencesSetRequest? = nil, completion: @escaping (_ data: MailpreferencesPreferences?, _ error: Error?) -> Void)
```

Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let mailpreferencesSetRequest = mailpreferencesSet_request(token: "token_example", master: false, categories: 123, frequencies: 123) // MailpreferencesSetRequest |  (optional)

// Switches categories on or off (double opt-in: pending until confirmed), sets frequencies, or switches all optional mail.
MailpreferencesAPI.mailpreferencesSet(mailpreferencesSetRequest: mailpreferencesSetRequest) { (response, error) in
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
 **mailpreferencesSetRequest** | [**MailpreferencesSetRequest**](MailpreferencesSetRequest.md) |  | [optional] 

### Return type

[**MailpreferencesPreferences**](MailpreferencesPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mailpreferencesUnsubscribeAll**
```swift
    open class func mailpreferencesUnsubscribeAll(mailpreferencesUnsubscribeAllRequest: MailpreferencesUnsubscribeAllRequest? = nil, completion: @escaping (_ data: MailpreferencesPreferences?, _ error: Error?) -> Void)
```

No optional mail any more: the master switch off and the address on the suppression list.

Optional: part of the feature set mailpreferences; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let mailpreferencesUnsubscribeAllRequest = mailpreferencesUnsubscribeAll_request(token: "token_example") // MailpreferencesUnsubscribeAllRequest |  (optional)

// No optional mail any more: the master switch off and the address on the suppression list.
MailpreferencesAPI.mailpreferencesUnsubscribeAll(mailpreferencesUnsubscribeAllRequest: mailpreferencesUnsubscribeAllRequest) { (response, error) in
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
 **mailpreferencesUnsubscribeAllRequest** | [**MailpreferencesUnsubscribeAllRequest**](MailpreferencesUnsubscribeAllRequest.md) |  | [optional] 

### Return type

[**MailpreferencesPreferences**](MailpreferencesPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

