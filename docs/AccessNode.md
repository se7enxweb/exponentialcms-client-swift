# AccessNode

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**nodeId** | **Int** | The node asked for. | 
**read** | **Bool** | Read it (content/read with its limitations). | 
**edit** | **Bool** | Edit its content (content/edit). | 
**remove** | **Bool** | Remove it (content/remove). | 
**hide** | **Bool** | Hide and reveal it (content/hide). | 
**move** | **Bool** | Move it away (content/move; where to is checked per target). | 
**addLocation** | **Bool** | Place its content at one more location. | 
**removeLocation** | **Bool** | Remove this location of its content. | 
**create** | **Bool** | Create something below it: true exactly when createClasses is not empty. | 
**createClasses** | **[String]** | The identifiers of the classes the requester may create below it (content/create with its class and parent class limitations); empty when none. | 
**editLanguages** | **[String]** | The locales of the translations of its content the requester may edit (eng-GB ...). | 
**createLanguages** | **[String]** | The locales the requester may add a translation of its content in. | 
**diff** | **Bool** | Compare the versions of its content (content/diff). | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


