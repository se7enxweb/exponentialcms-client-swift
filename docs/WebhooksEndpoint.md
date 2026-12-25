# WebhooksEndpoint

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** |  | 
**url** | **String** | Scheme, host and path; the query and user part are not shown. | 
**events** | **[String]** |  | 
**siteAccesses** | **[String]** |  | 
**classes** | **[String]** |  | 
**subtrees** | **[Int]** |  | 
**payload** | **String** |  | 
**delivery** | **String** |  | 
**enabled** | **Bool** |  | 
**secretSet** | **Bool** | The signing secret is stored (Setup &gt; Secrets); never the secret. | 
**problem** | **String** | Why the end point gets nothing; null when it works. | 
**warnings** | **[String]** |  | 
**waiting** | **Int** |  | 
**failed** | **Int** |  | 
**lastResult** | **String** |  | 
**lastTime** | **String** |  | 
**source** | **String** | ini: set in graphql.ini; table: kept in the database (exp_webhook_endpoint). | 
**readOnly** | **Bool** | An end point of graphql.ini: webhooks.update and webhooks.delete refuse it (ini_endpoint); exp:graphql:webhooks --import moves it into the table. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


