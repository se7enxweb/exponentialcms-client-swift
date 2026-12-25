# CommunityAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**communityCommentsAdd**](CommunityAPI.md#communitycommentsadd) | **POST** /community/comments | Comments on a node, as the requester (anonymous when the anonymous role may).
[**communityCommentsList**](CommunityAPI.md#communitycommentslist) | **GET** /community/comments | The comments below a node, oldest or newest first.
[**communityCommentsModerate**](CommunityAPI.md#communitycommentsmoderate) | **POST** /community/comments/{nodeId}/moderate | Hides or reveals a comment or a review (moderation).
[**communityPollsResults**](CommunityAPI.md#communitypollsresults) | **GET** /community/polls/{nodeId}/results | The votes of a poll per choice; vote with forms.submit.
[**communityReviewsAdd**](CommunityAPI.md#communityreviewsadd) | **POST** /community/reviews | Reviews a product: the fields of the review class, rating 1 to 5.
[**communityReviewsList**](CommunityAPI.md#communityreviewslist) | **GET** /community/reviews | The reviews of a product, newest first, with the average and the stars.


# **communityCommentsAdd**
```swift
    open class func communityCommentsAdd(communityCommentsAddRequest: CommunityCommentsAddRequest, completion: @escaping (_ data: CommunityEntry?, _ error: Error?) -> Void)
```

Comments on a node, as the requester (anonymous when the anonymous role may).

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let communityCommentsAddRequest = communityCommentsAdd_request(nodeId: 123, fields: 123) // CommunityCommentsAddRequest | 

// Comments on a node, as the requester (anonymous when the anonymous role may).
CommunityAPI.communityCommentsAdd(communityCommentsAddRequest: communityCommentsAddRequest) { (response, error) in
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
 **communityCommentsAddRequest** | [**CommunityCommentsAddRequest**](CommunityCommentsAddRequest.md) |  | 

### Return type

[**CommunityEntry**](CommunityEntry.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **communityCommentsList**
```swift
    open class func communityCommentsList(nodeId: Int, order: Order_communityCommentsList? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: CommunityEntries?, _ error: Error?) -> Void)
```

The comments below a node, oldest or newest first.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let order = "order_example" // String |  (optional) (default to .oldest)
let limit = 987 // Int |  (optional) (default to 25)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The comments below a node, oldest or newest first.
CommunityAPI.communityCommentsList(nodeId: nodeId, order: order, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **order** | **String** |  | [optional] [default to .oldest]
 **limit** | **Int** |  | [optional] [default to 25]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommunityEntries**](CommunityEntries.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **communityCommentsModerate**
```swift
    open class func communityCommentsModerate(nodeId: Int, communityCommentsModerateRequest: CommunityCommentsModerateRequest, completion: @escaping (_ data: CommunityEntry?, _ error: Error?) -> Void)
```

Hides or reveals a comment or a review (moderation).

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let communityCommentsModerateRequest = communityCommentsModerate_request(action: "action_example") // CommunityCommentsModerateRequest | 

// Hides or reveals a comment or a review (moderation).
CommunityAPI.communityCommentsModerate(nodeId: nodeId, communityCommentsModerateRequest: communityCommentsModerateRequest) { (response, error) in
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
 **communityCommentsModerateRequest** | [**CommunityCommentsModerateRequest**](CommunityCommentsModerateRequest.md) |  | 

### Return type

[**CommunityEntry**](CommunityEntry.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **communityPollsResults**
```swift
    open class func communityPollsResults(nodeId: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: CommunityPollResults?, _ error: Error?) -> Void)
```

The votes of a poll per choice; vote with forms.submit.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The votes of a poll per choice; vote with forms.submit.
CommunityAPI.communityPollsResults(nodeId: nodeId, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommunityPollResults**](CommunityPollResults.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **communityReviewsAdd**
```swift
    open class func communityReviewsAdd(communityReviewsAddRequest: CommunityReviewsAddRequest, completion: @escaping (_ data: CommunityEntry?, _ error: Error?) -> Void)
```

Reviews a product: the fields of the review class, rating 1 to 5.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let communityReviewsAddRequest = communityReviewsAdd_request(nodeId: 123, fields: 123) // CommunityReviewsAddRequest | 

// Reviews a product: the fields of the review class, rating 1 to 5.
CommunityAPI.communityReviewsAdd(communityReviewsAddRequest: communityReviewsAddRequest) { (response, error) in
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
 **communityReviewsAddRequest** | [**CommunityReviewsAddRequest**](CommunityReviewsAddRequest.md) |  | 

### Return type

[**CommunityEntry**](CommunityEntry.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **communityReviewsList**
```swift
    open class func communityReviewsList(nodeId: Int, limit: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: CommunityReviews?, _ error: Error?) -> Void)
```

The reviews of a product, newest first, with the average and the stars.

Optional: part of the feature set community; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let limit = 987 // Int |  (optional) (default to 25)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The reviews of a product, newest first, with the average and the stars.
CommunityAPI.communityReviewsList(nodeId: nodeId, limit: limit, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **limit** | **Int** |  | [optional] [default to 25]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommunityReviews**](CommunityReviews.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

