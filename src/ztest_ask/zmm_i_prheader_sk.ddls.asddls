@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Header Data'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZMM_I_PrHeader_SK as select from I_PurchaseRequisitionAPI01
 composition [0..*] of ZMM_I_PrItem_SK as _Item //on _Item.PurchaseRequisition = $projection.PurchaseRequisition
  //association [0..*] to ZMM_I_PrItem as _Item on _Item.PurchaseRequisition = $projection.PurchaseRequisition
{
  key PurchaseRequisition,
      PurReqnDescription,
      PurchaseRequisitionType,
      LastChangeDateTime,
      /* Associations */
      _Item
}
