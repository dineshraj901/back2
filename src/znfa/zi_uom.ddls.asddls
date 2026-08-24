@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'UOM'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_UOM
  as select distinct from I_Product
  //composition of target_data_source_name as _association_name
{
  key Product,
  PurchaseOrderQuantityUnit

      //  _association_name // Make association public
}
