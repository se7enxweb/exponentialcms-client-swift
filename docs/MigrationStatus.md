# MigrationStatus

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**pending** | **Int** | Migrations that wait to be applied. | 
**failed** | **Int** |  | 
**orphans** | **Int** | Records whose migration file is gone. | 
**total** | **Int** |  | 
**ready** | **Bool** | The tables of the migrations exist. | 
**environment** | **String** |  | 
**engine** | **String** | The database engine: mysql, postgresql, sqlite, oracle, mongodb. | 
**lock** | **String** | Who holds the lock of the installation (empty: nobody). | 
**warnings** | **[String]** |  | 
**errors** | **[String]** |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


