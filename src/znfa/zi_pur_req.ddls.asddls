@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase requisition Interface'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PUR_REQ as select from I_PurchaseRequisitionAPI01 
//composition of target_data_source_name as _association_name
{
    key PurchaseRequisition
    //_association_name // Make association public
}
