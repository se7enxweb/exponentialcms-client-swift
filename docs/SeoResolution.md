# SeoResolution

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**path** | **String** | The address asked for, normalized. | 
**kind** | **String** |  | 
**status** | **Int** | The HTTP status the site answers: 200, 301, 302, 303, 307, 308, 403 or 404. | 
**location** | **String** | redirect: the target, an address of the site (leading slash) or a full URL. | 
**nodeId** | **Int** |  | 
**contentId** | **Int** |  | 
**classIdentifier** | **String** |  | 
**canonical** | **String** | content: the main address of the location (leading slash). | 
**kernelError** | **Int** | The kernel error the site shows for the address (eZError kernel numbers): 1 access denied (forbidden), 3 not available (no such location), 20 module not found (nothing at the address); null for every other answer. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


