# CommerceAPI

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**commerceBasketAdd**](CommerceAPI.md#commercebasketadd) | **POST** /commerce/basket/lines | Puts a product into the basket, with its options, as the shop&#39;s add-to-basket does (workflows included).
[**commerceBasketCreate**](CommerceAPI.md#commercebasketcreate) | **POST** /commerce/basket | A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs.
[**commerceBasketGet**](CommerceAPI.md#commercebasketget) | **GET** /commerce/basket | The basket with its lines, VAT per rate, shipping and totals.
[**commerceBasketRemove**](CommerceAPI.md#commercebasketremove) | **DELETE** /commerce/basket/lines/{lineId} | Removes a line.
[**commerceBasketUpdate**](CommerceAPI.md#commercebasketupdate) | **PATCH** /commerce/basket/lines/{lineId} | Sets the quantity of a line (0 removes it), or its options (the line is put in again with them).
[**commerceCheckoutCancel**](CommerceAPI.md#commercecheckoutcancel) | **POST** /commerce/checkout/cancel | Drops the temporary order: the basket is the buyer&#39;s again.
[**commerceCheckoutConfirm**](CommerceAPI.md#commercecheckoutconfirm) | **POST** /commerce/checkout/confirm | Runs the shop&#39;s checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback.
[**commerceCheckoutStart**](CommerceAPI.md#commercecheckoutstart) | **POST** /commerce/checkout | Makes the temporary order of the basket with the buyer&#39;s account and address, and the shop&#39;s confirm step (shipping, discounts): nothing is charged.
[**commerceOrder**](CommerceAPI.md#commerceorder) | **GET** /commerce/orders/{orderId} | One of the requester&#39;s orders with its lines, extra items and status history.
[**commerceOrders**](CommerceAPI.md#commerceorders) | **GET** /commerce/orders | The requester&#39;s orders, newest first (archived ones too).
[**commerceProduct**](CommerceAPI.md#commerceproduct) | **GET** /commerce/products/{nodeId} | One product with its price, fields and the options a buyer chooses.
[**commerceProducts**](CommerceAPI.md#commerceproducts) | **GET** /commerce/products | Products below a node (all products by default), by name or newest first, or by words in name, number and description.
[**commerceWishlistAdd**](CommerceAPI.md#commercewishlistadd) | **POST** /commerce/wishlist/items | Puts a product on the wish list (once).
[**commerceWishlistGet**](CommerceAPI.md#commercewishlistget) | **GET** /commerce/wishlist | The requester&#39;s wish list with the products&#39; prices now.
[**commerceWishlistRemove**](CommerceAPI.md#commercewishlistremove) | **DELETE** /commerce/wishlist/items/{itemId} | Takes an item off the wish list.


# **commerceBasketAdd**
```swift
    open class func commerceBasketAdd(commerceBasketAddRequest: CommerceBasketAddRequest, completion: @escaping (_ data: CommerceBasket?, _ error: Error?) -> Void)
```

Puts a product into the basket, with its options, as the shop's add-to-basket does (workflows included).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let commerceBasketAddRequest = commerceBasketAdd_request(nodeId: 123, quantity: 123, options: 123) // CommerceBasketAddRequest | 

// Puts a product into the basket, with its options, as the shop's add-to-basket does (workflows included).
CommerceAPI.commerceBasketAdd(commerceBasketAddRequest: commerceBasketAddRequest) { (response, error) in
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
 **commerceBasketAddRequest** | [**CommerceBasketAddRequest**](CommerceBasketAddRequest.md) |  | 

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceBasketCreate**
```swift
    open class func commerceBasketCreate(completion: @escaping (_ data: CommerceBasket?, _ error: Error?) -> Void)
```

A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient


// A basket: for an anonymous client a new one with its token (send it back in X-Exponential-Basket); for a signed-in user theirs.
CommerceAPI.commerceBasketCreate() { (response, error) in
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

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceBasketGet**
```swift
    open class func commerceBasketGet(ifNoneMatch: String? = nil, completion: @escaping (_ data: CommerceBasket?, _ error: Error?) -> Void)
```

The basket with its lines, VAT per rate, shipping and totals.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The basket with its lines, VAT per rate, shipping and totals.
CommerceAPI.commerceBasketGet(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceBasketRemove**
```swift
    open class func commerceBasketRemove(lineId: Int, completion: @escaping (_ data: CommerceBasket?, _ error: Error?) -> Void)
```

Removes a line.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let lineId = 987 // Int | 

// Removes a line.
CommerceAPI.commerceBasketRemove(lineId: lineId) { (response, error) in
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
 **lineId** | **Int** |  | 

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceBasketUpdate**
```swift
    open class func commerceBasketUpdate(lineId: Int, commerceBasketUpdateRequest: CommerceBasketUpdateRequest? = nil, completion: @escaping (_ data: CommerceBasket?, _ error: Error?) -> Void)
```

Sets the quantity of a line (0 removes it), or its options (the line is put in again with them).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let lineId = 987 // Int | 
let commerceBasketUpdateRequest = commerceBasketUpdate_request(quantity: 123, options: 123) // CommerceBasketUpdateRequest |  (optional)

// Sets the quantity of a line (0 removes it), or its options (the line is put in again with them).
CommerceAPI.commerceBasketUpdate(lineId: lineId, commerceBasketUpdateRequest: commerceBasketUpdateRequest) { (response, error) in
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
 **lineId** | **Int** |  | 
 **commerceBasketUpdateRequest** | [**CommerceBasketUpdateRequest**](CommerceBasketUpdateRequest.md) |  | [optional] 

### Return type

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceCheckoutCancel**
```swift
    open class func commerceCheckoutCancel(completion: @escaping (_ data: CommerceBasket?, _ error: Error?) -> Void)
```

Drops the temporary order: the basket is the buyer's again.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient


// Drops the temporary order: the basket is the buyer's again.
CommerceAPI.commerceCheckoutCancel() { (response, error) in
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

[**CommerceBasket**](CommerceBasket.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceCheckoutConfirm**
```swift
    open class func commerceCheckoutConfirm(completion: @escaping (_ data: CommerceCheckout?, _ error: Error?) -> Void)
```

Runs the shop's checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient


// Runs the shop's checkout of the temporary order: the order completes, or the payment gateway takes over and completes it on its callback.
CommerceAPI.commerceCheckoutConfirm() { (response, error) in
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

[**CommerceCheckout**](CommerceCheckout.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceCheckoutStart**
```swift
    open class func commerceCheckoutStart(commerceCheckoutStartRequest: CommerceCheckoutStartRequest, completion: @escaping (_ data: CommerceCheckout?, _ error: Error?) -> Void)
```

Makes the temporary order of the basket with the buyer's account and address, and the shop's confirm step (shipping, discounts): nothing is charged.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let commerceCheckoutStartRequest = commerceCheckoutStart_request(firstName: "firstName_example", lastName: "lastName_example", email: "email_example", street1: "street1_example", street2: "street2_example", zip: "zip_example", city: "city_example", state: "state_example", country: "country_example", phone: "phone_example", comment: "comment_example") // CommerceCheckoutStartRequest | 

// Makes the temporary order of the basket with the buyer's account and address, and the shop's confirm step (shipping, discounts): nothing is charged.
CommerceAPI.commerceCheckoutStart(commerceCheckoutStartRequest: commerceCheckoutStartRequest) { (response, error) in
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
 **commerceCheckoutStartRequest** | [**CommerceCheckoutStartRequest**](CommerceCheckoutStartRequest.md) |  | 

### Return type

[**CommerceCheckout**](CommerceCheckout.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceOrder**
```swift
    open class func commerceOrder(orderId: Int, ifNoneMatch: String? = nil, completion: @escaping (_ data: CommerceOrderDetail?, _ error: Error?) -> Void)
```

One of the requester's orders with its lines, extra items and status history.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let orderId = 987 // Int | 
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One of the requester's orders with its lines, extra items and status history.
CommerceAPI.commerceOrder(orderId: orderId, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **orderId** | **Int** |  | 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommerceOrderDetail**](CommerceOrderDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceOrders**
```swift
    open class func commerceOrders(limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: CommerceOrders?, _ error: Error?) -> Void)
```

The requester's orders, newest first (archived ones too).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let limit = 987 // Int |  (optional) (default to 25)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The requester's orders, newest first (archived ones too).
CommerceAPI.commerceOrders(limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **limit** | **Int** |  | [optional] [default to 25]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommerceOrders**](CommerceOrders.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceProduct**
```swift
    open class func commerceProduct(nodeId: Int, currency: String? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: CommerceProductDetail?, _ error: Error?) -> Void)
```

One product with its price, fields and the options a buyer chooses.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let nodeId = 987 // Int | 
let currency = "currency_example" // String | Also the price in this currency (ISO 4217), by the currency table. (optional)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// One product with its price, fields and the options a buyer chooses.
CommerceAPI.commerceProduct(nodeId: nodeId, currency: currency, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **currency** | **String** | Also the price in this currency (ISO 4217), by the currency table. | [optional] 
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommerceProductDetail**](CommerceProductDetail.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceProducts**
```swift
    open class func commerceProducts(parentNodeId: Int? = nil, q: String? = nil, sort: Sort_commerceProducts? = nil, currency: String? = nil, limit: Int? = nil, offset: Int? = nil, ifNoneMatch: String? = nil, completion: @escaping (_ data: CommerceProducts?, _ error: Error?) -> Void)
```

Products below a node (all products by default), by name or newest first, or by words in name, number and description.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let parentNodeId = 987 // Int |  (optional) (default to 1)
let q = "q_example" // String |  (optional)
let sort = "sort_example" // String |  (optional) (default to .name)
let currency = "currency_example" // String | Also the price in this currency (ISO 4217), by the currency table. (optional)
let limit = 987 // Int |  (optional) (default to 25)
let offset = 987 // Int |  (optional) (default to 0)
let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// Products below a node (all products by default), by name or newest first, or by words in name, number and description.
CommerceAPI.commerceProducts(parentNodeId: parentNodeId, q: q, sort: sort, currency: currency, limit: limit, offset: offset, ifNoneMatch: ifNoneMatch) { (response, error) in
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
 **parentNodeId** | **Int** |  | [optional] [default to 1]
 **q** | **String** |  | [optional] 
 **sort** | **String** |  | [optional] [default to .name]
 **currency** | **String** | Also the price in this currency (ISO 4217), by the currency table. | [optional] 
 **limit** | **Int** |  | [optional] [default to 25]
 **offset** | **Int** |  | [optional] [default to 0]
 **ifNoneMatch** | **String** | The ETag of an answer the client has: 304 when it is still current. | [optional] 

### Return type

[**CommerceProducts**](CommerceProducts.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceWishlistAdd**
```swift
    open class func commerceWishlistAdd(commerceWishlistAddRequest: CommerceWishlistAddRequest, completion: @escaping (_ data: CommerceWishlist?, _ error: Error?) -> Void)
```

Puts a product on the wish list (once).

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let commerceWishlistAddRequest = commerceWishlistAdd_request(nodeId: 123, options: 123) // CommerceWishlistAddRequest | 

// Puts a product on the wish list (once).
CommerceAPI.commerceWishlistAdd(commerceWishlistAddRequest: commerceWishlistAddRequest) { (response, error) in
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
 **commerceWishlistAddRequest** | [**CommerceWishlistAddRequest**](CommerceWishlistAddRequest.md) |  | 

### Return type

[**CommerceWishlist**](CommerceWishlist.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceWishlistGet**
```swift
    open class func commerceWishlistGet(ifNoneMatch: String? = nil, completion: @escaping (_ data: CommerceWishlist?, _ error: Error?) -> Void)
```

The requester's wish list with the products' prices now.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let ifNoneMatch = "ifNoneMatch_example" // String | The ETag of an answer the client has: 304 when it is still current. (optional)

// The requester's wish list with the products' prices now.
CommerceAPI.commerceWishlistGet(ifNoneMatch: ifNoneMatch) { (response, error) in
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

[**CommerceWishlist**](CommerceWishlist.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **commerceWishlistRemove**
```swift
    open class func commerceWishlistRemove(itemId: Int, completion: @escaping (_ data: CommerceWishlist?, _ error: Error?) -> Void)
```

Takes an item off the wish list.

Optional: part of the feature set commerce; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import ExponentialClient

let itemId = 987 // Int | 

// Takes an item off the wish list.
CommerceAPI.commerceWishlistRemove(itemId: itemId) { (response, error) in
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

### Return type

[**CommerceWishlist**](CommerceWishlist.md)

### Authorization

[bearer](../README.md#bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

