@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CUSTOMER VIEW IN SAP F4'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define root view entity ZI_CUSTOMER as select from I_Customer
{
    key Customer,
    CustomerName
   
}
