@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'INTERFACE VIEW FOR TESTING'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_TESTINGCDS as select from I_Product

{
    
  key Product,
  Division
}
