# UsersUser

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **Int** | The content object id of the account. | 
**login** | **String** |  | 
**email** | **String** | Only for a requester who may assign roles (role/assign); null otherwise. | 
**name** | **String** |  | 
**states** | **[String]** | The most pressing first; active when none applies. | 
**enabled** | **Bool** |  | 
**unactivated** | **Bool** | Disabled and still waiting for its activation. | 
**locked** | **Bool** | More failed sign-ins than [UserSettings] MaxNumberOfFailedLogin allows. | 
**failedLoginAttempts** | **Int** |  | 
**loginCount** | **Int** |  | 
**lastLogin** | **Date** | The last sign-in or the last request after a longer pause; null: never. | 
**idleDays** | **Int** | Whole days since lastLogin; null: never. | 
**object** | **String** | The state of the account&#39;s content object. | 
**mainNodeId** | **Int** |  | 
**groups** | [UsersGroupRef] | The parents of its locations. | 
**roles** | **[String]** | The names of the roles assigned to it or to a group above it. | 
**sharedLogin** | **Int** | How many listed accounts have this login, in any case (1: only this one). | 
**sharedEmail** | **Int** | How many listed accounts have this address (1: only this one); null without role/assign. | 
**maxLogin** | **Int** | Simultaneous sign-ins allowed; null: no limit. | 
**created** | **Date** |  | 
**modified** | **Date** |  | 
**roleAssignments** | [UsersRoleAssignment] |  | 
**fields** | [UsersField] |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


