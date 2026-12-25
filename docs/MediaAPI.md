# MediaAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**mediaAliases**](MediaAPI.md#mediaaliases) | **GET** /media/aliases | The image aliases of the site: sizes, filters and the formats it negotiates.
[**mediaFocalPointSet**](MediaAPI.md#mediafocalpointset) | **POST** /media/images/{contentId}/{attribute}/focal-point | Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester.
[**mediaImage**](MediaAPI.md#mediaimage) | **GET** /media/images/{contentId}/{attribute} | An image field: its variations, a srcset, the focal point and crop, the alternative text.
[**mediaMetadata**](MediaAPI.md#mediametadata) | **GET** /media/files/{contentId}/{attribute} | An image or file field: name, type, size, dimensions, PDF pages and EXIF without position.
[**mediaUploadCommit**](MediaAPI.md#mediauploadcommit) | **POST** /media/uploads/{uploadId}/commit | Writes a received and checked upload into its field of the draft (the draft is not published).
[**mediaUploadSign**](MediaAPI.md#mediauploadsign) | **POST** /media/uploads | A short-lived signed address to send one file to, for a file field of a draft of the requester.
[**mediaUploadStatus**](MediaAPI.md#mediauploadstatus) | **GET** /media/uploads/{uploadId} | An upload of the requester: received, refused with the reason, committed.


# **mediaAliases**
```swift
    open class func mediaAliases(ifNoneMatch: String? = nil, completion: @escaping (_ data: MediaAliases?, _ error: Error?) -> Void)
```

The image aliases of the site: sizes, filters and the formats it negotiates.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The image aliases of the site: sizes, filters and the formats it negotiates.
MediaAPI.mediaAliases(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**MediaAliases**](MediaAliases.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaFocalPointSet**
```swift
    open class func mediaFocalPointSet(contentId: Int, attribute: String, mediaFocalPointSetRequest: MediaFocalPointSetRequest, completion: @escaping (_ data: MediaFocalPointResult?, _ error: Error?) -> Void)
```

Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let contentId = 987 // Int | 
let attribute = "attribute_example" // String | 
let mediaFocalPointSetRequest = mediaFocalPointSet_request(version: 123, language: "language_example", focalPoint: MediaFocalPoint(x: 123, y: 123), crop: MediaCrop(x: 123, y: 123, width: 123, height: 123)) // MediaFocalPointSetRequest | 

// Sets (or removes, with null) the focal point and the crop rectangle of an image field in a draft of the requester.
MediaAPI.mediaFocalPointSet(contentId: contentId, attribute: attribute, mediaFocalPointSetRequest: mediaFocalPointSetRequest) { (response, error) in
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
 **contentId** | **Int** |  | 
 **attribute** | **String** |  | 
 **mediaFocalPointSetRequest** | [**MediaFocalPointSetRequest**](MediaFocalPointSetRequest.md) |  | 

### Return type

[**MediaFocalPointResult**](MediaFocalPointResult.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaImage**
```swift
    open class func mediaImage(contentId: Int, attribute: String, language: String? = nil, aliases: [String]? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: MediaImage?, _ error: Error?) -> Void)
```

An image field: its variations, a srcset, the focal point and crop, the alternative text.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let contentId = 987 // Int | 
let attribute = "attribute_example" // String | 
let language = "language_example" // String |  (optional)
let aliases = ["inner_example"] // [String] | The aliases to answer (default: every alias of AliasList[]). (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// An image field: its variations, a srcset, the focal point and crop, the alternative text.
MediaAPI.mediaImage(contentId: contentId, attribute: attribute, language: language, aliases: aliases, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **contentId** | **Int** |  | 
 **attribute** | **String** |  | 
 **language** | **String** |  | [optional] 
 **aliases** | [**[String]**](String.md) | The aliases to answer (default: every alias of AliasList[]). | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**MediaImage**](MediaImage.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaMetadata**
```swift
    open class func mediaMetadata(contentId: Int, attribute: String, language: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: MediaMetadata?, _ error: Error?) -> Void)
```

An image or file field: name, type, size, dimensions, PDF pages and EXIF without position.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let contentId = 987 // Int | 
let attribute = "attribute_example" // String | 
let language = "language_example" // String |  (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// An image or file field: name, type, size, dimensions, PDF pages and EXIF without position.
MediaAPI.mediaMetadata(contentId: contentId, attribute: attribute, language: language, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **contentId** | **Int** |  | 
 **attribute** | **String** |  | 
 **language** | **String** |  | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**MediaMetadata**](MediaMetadata.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaUploadCommit**
```swift
    open class func mediaUploadCommit(uploadId: String, mediaUploadCommitRequest: MediaUploadCommitRequest? = nil, completion: @escaping (_ data: MediaUpload?, _ error: Error?) -> Void)
```

Writes a received and checked upload into its field of the draft (the draft is not published).

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let uploadId = "uploadId_example" // String | 
let mediaUploadCommitRequest = mediaUploadCommit_request(text: "text_example") // MediaUploadCommitRequest |  (optional)

// Writes a received and checked upload into its field of the draft (the draft is not published).
MediaAPI.mediaUploadCommit(uploadId: uploadId, mediaUploadCommitRequest: mediaUploadCommitRequest) { (response, error) in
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
 **uploadId** | **String** |  | 
 **mediaUploadCommitRequest** | [**MediaUploadCommitRequest**](MediaUploadCommitRequest.md) |  | [optional] 

### Return type

[**MediaUpload**](MediaUpload.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaUploadSign**
```swift
    open class func mediaUploadSign(mediaUploadSignRequest: MediaUploadSignRequest, completion: @escaping (_ data: MediaUploadSigned?, _ error: Error?) -> Void)
```

A short-lived signed address to send one file to, for a file field of a draft of the requester.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let mediaUploadSignRequest = mediaUploadSign_request(contentId: 123, version: 123, attribute: "attribute_example", language: "language_example", name: "name_example", type: "type_example", size: 123) // MediaUploadSignRequest | 

// A short-lived signed address to send one file to, for a file field of a draft of the requester.
MediaAPI.mediaUploadSign(mediaUploadSignRequest: mediaUploadSignRequest) { (response, error) in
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
 **mediaUploadSignRequest** | [**MediaUploadSignRequest**](MediaUploadSignRequest.md) |  | 

### Return type

[**MediaUploadSigned**](MediaUploadSigned.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **mediaUploadStatus**
```swift
    open class func mediaUploadStatus(uploadId: String, ifNoneMatch: String? = nil, completion: @escaping (_ data: MediaUpload?, _ error: Error?) -> Void)
```

An upload of the requester: received, refused with the reason, committed.

Optional: part of the feature set media; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let uploadId = "uploadId_example" // String | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// An upload of the requester: received, refused with the reason, committed.
MediaAPI.mediaUploadStatus(uploadId: uploadId, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **uploadId** | **String** |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**MediaUpload**](MediaUpload.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

