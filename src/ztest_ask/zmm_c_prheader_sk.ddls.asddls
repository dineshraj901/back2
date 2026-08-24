@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Header Data Consumption'
//@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZMM_C_PrHeader_SK as projection on ZMM_I_PrHeader_SK
{
    key PurchaseRequisition,
    PurReqnDescription,
    PurchaseRequisitionType,
    LastChangeDateTime,
    /* Associations */
    _Item
}
