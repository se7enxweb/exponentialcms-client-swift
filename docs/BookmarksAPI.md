# BookmarksAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**bookmarksAdd**](BookmarksAPI.md#bookmarksadd) | **POST** /bookmarks/bookmarks | Bookmarks a node the user may read, optionally in one of their folders.
[**bookmarksFolders**](BookmarksAPI.md#bookmarksfolders) | **GET** /bookmarks/folders | The user&#39;s bookmark folders.
[**bookmarksList**](BookmarksAPI.md#bookmarkslist) | **GET** /bookmarks/bookmarks | The user&#39;s bookmarks: all of them, or those of one folder (0: the top level).
[**bookmarksRemove**](BookmarksAPI.md#bookmarksremove) | **DELETE** /bookmarks/bookmarks/{id} | Removes one of the user&#39;s bookmarks.


# **bookmarksAdd**
```swift
    open class func bookmarksAdd(bookmarksAddRequest: BookmarksAddRequest, completion: @escaping (_ data: BookmarksBookmark?, _ error: Error?) -> Void)
```

Bookmarks a node the user may read, optionally in one of their folders.

Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let bookmarksAddRequest = bookmarksAdd_request(nodeId: 123, folderId: 123) // BookmarksAddRequest | 

// Bookmarks a node the user may read, optionally in one of their folders.
BookmarksAPI.bookmarksAdd(bookmarksAddRequest: bookmarksAddRequest) { (response, error) in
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
 **bookmarksAddRequest** | [**BookmarksAddRequest**](BookmarksAddRequest.md) |  | 

### Return type

[**BookmarksBookmark**](BookmarksBookmark.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bookmarksFolders**
```swift
    open class func bookmarksFolders(ifNoneMatch: String? = nil, completion: @escaping (_ data: BookmarksFolders?, _ error: Error?) -> Void)
```

The user's bookmark folders.

Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The user's bookmark folders.
BookmarksAPI.bookmarksFolders(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**BookmarksFolders**](BookmarksFolders.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bookmarksList**
```swift
    open class func bookmarksList(folderId: Int? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: BookmarksBookmarks?, _ error: Error?) -> Void)
```

The user's bookmarks: all of them, or those of one folder (0: the top level).

Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let folderId = 987 // Int |  (optional)
let limit = 987 // Int |  (optional) (default to 50)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The user's bookmarks: all of them, or those of one folder (0: the top level).
BookmarksAPI.bookmarksList(folderId: folderId, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **folderId** | **Int** |  | [optional] 
 **limit** | **Int** |  | [optional] [default to 50]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**BookmarksBookmarks**](BookmarksBookmarks.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **bookmarksRemove**
```swift
    open class func bookmarksRemove(id: Int, completion: @escaping (_ data: BookmarksBookmarks?, _ error: Error?) -> Void)
```

Removes one of the user's bookmarks.

Optional: part of the feature set bookmarks; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let id = 987 // Int | 

// Removes one of the user's bookmarks.
BookmarksAPI.bookmarksRemove(id: id) { (response, error) in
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

[**BookmarksBookmarks**](BookmarksBookmarks.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

