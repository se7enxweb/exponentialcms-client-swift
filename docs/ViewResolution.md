# ViewResolution

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**path** | **String** | The address asked for, normalized, without its view parameters; for nodeId the address of the location. | 
**kind** | **String** |  | 
**status** | **Int** | The HTTP status the site answers: 200, 301, 302, 303, 307, 308, 403 or 404. | 
**location** | **String** | redirect: the target, an address of the site (leading slash, with the view parameters) or a full URL. | 
**siteaccess** | **String** | The siteaccess the answer was made in (its aliases, override.ini and designs). | 
**node** | [**ViewNode**](ViewNode.md) |  | 
**viewMode** | **String** |  | 
**_override** | [**ViewOverride**](ViewOverride.md) |  | 
**template** | [**ViewTemplate**](ViewTemplate.md) |  | 
**viewParameters** | [String: ViewResolutionViewParametersValue] | The view parameters of the address, /(offset)/10 as {\&quot;offset\&quot;:10}. | 
**kernelError** | **Int** | The kernel error the site shows for the address (eZError kernel numbers), so a front end can draw the same error page: 1 access denied (forbidden), 3 not available (no such location), 20 module not found (nothing at the address; the site names the first part of the address). Null for content, redirects, modules, and the notFound answers the site does not show as one of these (a hidden location, a class the contract does not show). | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


