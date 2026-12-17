# FormsDefinition

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**nodeId** | **Int** |  | 
**objectId** | **Int** |  | 
**name** | **String** |  | 
**classIdentifier** | **String** |  | 
**collectorType** | **String** | collect.ini: feedback, poll, form ... | 
**anonymous** | **Bool** | Anonymous users may submit it. | 
**handling** | **String** | unique: one submission per user; overwrite: a new one replaces it. | 
**apiSubmittable** | **Bool** | false: a required field of the form is hidden by graphql.ini (HiddenFieldList[], HiddenDatatypeList[]), so the API cannot submit it; formsSubmit answers 409 not_api_submittable. | 
**fields** | [FormsField] |  | 
**schema** | **JSONValue** | The JSON Schema (draft 2020-12) of the values of a submission. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


