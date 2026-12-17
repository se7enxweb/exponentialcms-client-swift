# NotificationsAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**notificationsDismiss**](NotificationsAPI.md#notificationsdismiss) | **DELETE** /notifications/notifications/{id} | Removes a notification of the requester.
[**notificationsGet**](NotificationsAPI.md#notificationsget) | **GET** /notifications/notifications/{id} | One notification of the requester.
[**notificationsList**](NotificationsAPI.md#notificationslist) | **GET** /notifications/notifications | The requester&#39;s notifications, newest first.
[**notificationsMarkAllRead**](NotificationsAPI.md#notificationsmarkallread) | **POST** /notifications/read-all | Marks every unread notification of the requester read, optionally of one type or source.
[**notificationsMarkRead**](NotificationsAPI.md#notificationsmarkread) | **POST** /notifications/notifications/{id}/read | Marks a notification read (or, with read false, unread again).
[**notificationsPreferences**](NotificationsAPI.md#notificationspreferences) | **GET** /notifications/preferences | The requester&#39;s own channels per notification type: which channels the site sends each type to and which are on.
[**notificationsPreferencesSet**](NotificationsAPI.md#notificationspreferencesset) | **PUT** /notifications/preferences | Switches a channel of a notification type on or off for the requester&#39;s own account; never the system channel, never a channel the site does not send the type to.
[**notificationsTypes**](NotificationsAPI.md#notificationstypes) | **GET** /notifications/types | The notification types of the installation and the channels each goes to here.
[**notificationsUnreadCount**](NotificationsAPI.md#notificationsunreadcount) | **GET** /notifications/unread-count | How many notifications of the requester are unread.


# **notificationsDismiss**
```swift
    open class func notificationsDismiss(id: Int, completion: @escaping (_ data: NotificationsChanged?, _ error: Error?) -> Void)
```

Removes a notification of the requester.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 

// Removes a notification of the requester.
NotificationsAPI.notificationsDismiss(id: id) { (response, error) in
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

[**NotificationsChanged**](NotificationsChanged.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsGet**
```swift
    open class func notificationsGet(id: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: NotificationsNotification?, _ error: Error?) -> Void)
```

One notification of the requester.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One notification of the requester.
NotificationsAPI.notificationsGet(id: id, ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**NotificationsNotification**](NotificationsNotification.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsList**
```swift
    open class func notificationsList(type: String? = nil, source: String? = nil, state: State_notificationsList? = nil, from: String? = nil, to: String? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: NotificationsPage?, _ error: Error?) -> Void)
```

The requester's notifications, newest first.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let type = "type_example" // String | A notification type, <source>.<event> (search.saved_matched ...). (optional)
let source = "source_example" // String |  (optional)
let state = "state_example" // String |  (optional) (default to .all)
let from = "from_example" // String | A day (YYYY-MM-DD), inclusive. (optional)
let to = "to_example" // String | A day (YYYY-MM-DD), inclusive. (optional)
let limit = 987 // Int |  (optional) (default to 20)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The requester's notifications, newest first.
NotificationsAPI.notificationsList(type: type, source: source, state: state, from: from, to: to, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **type** | **String** | A notification type, &lt;source&gt;.&lt;event&gt; (search.saved_matched ...). | [optional] 
 **source** | **String** |  | [optional] 
 **state** | **String** |  | [optional] [default to .all]
 **from** | **String** | A day (YYYY-MM-DD), inclusive. | [optional] 
 **to** | **String** | A day (YYYY-MM-DD), inclusive. | [optional] 
 **limit** | **Int** |  | [optional] [default to 20]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**NotificationsPage**](NotificationsPage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsMarkAllRead**
```swift
    open class func notificationsMarkAllRead(notificationsMarkAllReadRequest: NotificationsMarkAllReadRequest? = nil, completion: @escaping (_ data: NotificationsChanged?, _ error: Error?) -> Void)
```

Marks every unread notification of the requester read, optionally of one type or source.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let notificationsMarkAllReadRequest = notificationsMarkAllRead_request(type: "type_example", source: "source_example") // NotificationsMarkAllReadRequest |  (optional)

// Marks every unread notification of the requester read, optionally of one type or source.
NotificationsAPI.notificationsMarkAllRead(notificationsMarkAllReadRequest: notificationsMarkAllReadRequest) { (response, error) in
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
 **notificationsMarkAllReadRequest** | [**NotificationsMarkAllReadRequest**](NotificationsMarkAllReadRequest.md) |  | [optional] 

### Return type

[**NotificationsChanged**](NotificationsChanged.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsMarkRead**
```swift
    open class func notificationsMarkRead(id: Int, notificationsMarkReadRequest: NotificationsMarkReadRequest? = nil, completion: @escaping (_ data: NotificationsNotification?, _ error: Error?) -> Void)
```

Marks a notification read (or, with read false, unread again).

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 
let notificationsMarkReadRequest = notificationsMarkRead_request(read: false) // NotificationsMarkReadRequest |  (optional)

// Marks a notification read (or, with read false, unread again).
NotificationsAPI.notificationsMarkRead(id: id, notificationsMarkReadRequest: notificationsMarkReadRequest) { (response, error) in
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
 **notificationsMarkReadRequest** | [**NotificationsMarkReadRequest**](NotificationsMarkReadRequest.md) |  | [optional] 

### Return type

[**NotificationsNotification**](NotificationsNotification.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsPreferences**
```swift
    open class func notificationsPreferences(ifNoneMatch: String? = nil, completion: @escaping (_ data: NotificationsPreferences?, _ error: Error?) -> Void)
```

The requester's own channels per notification type: which channels the site sends each type to and which are on.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The requester's own channels per notification type: which channels the site sends each type to and which are on.
NotificationsAPI.notificationsPreferences(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**NotificationsPreferences**](NotificationsPreferences.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsPreferencesSet**
```swift
    open class func notificationsPreferencesSet(notificationsPreferencesSetRequest: NotificationsPreferencesSetRequest, completion: @escaping (_ data: NotificationsTypePreference?, _ error: Error?) -> Void)
```

Switches a channel of a notification type on or off for the requester's own account; never the system channel, never a channel the site does not send the type to.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let notificationsPreferencesSetRequest = notificationsPreferencesSet_request(type: "type_example", channel: "channel_example", enabled: false) // NotificationsPreferencesSetRequest | 

// Switches a channel of a notification type on or off for the requester's own account; never the system channel, never a channel the site does not send the type to.
NotificationsAPI.notificationsPreferencesSet(notificationsPreferencesSetRequest: notificationsPreferencesSetRequest) { (response, error) in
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
 **notificationsPreferencesSetRequest** | [**NotificationsPreferencesSetRequest**](NotificationsPreferencesSetRequest.md) |  | 

### Return type

[**NotificationsTypePreference**](NotificationsTypePreference.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsTypes**
```swift
    open class func notificationsTypes(ifNoneMatch: String? = nil, completion: @escaping (_ data: NotificationsTypes?, _ error: Error?) -> Void)
```

The notification types of the installation and the channels each goes to here.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The notification types of the installation and the channels each goes to here.
NotificationsAPI.notificationsTypes(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**NotificationsTypes**](NotificationsTypes.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **notificationsUnreadCount**
```swift
    open class func notificationsUnreadCount(ifNoneMatch: String? = nil, completion: @escaping (_ data: NotificationsCount?, _ error: Error?) -> Void)
```

How many notifications of the requester are unread.

Optional: part of the feature set notifications; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// How many notifications of the requester are unread.
NotificationsAPI.notificationsUnreadCount(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**NotificationsCount**](NotificationsCount.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

