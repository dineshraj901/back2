@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN HEADER PROJECTION VIEW'
@Metadata.ignorePropagatedAnnotations: true
 @ObjectModel.supportedCapabilities: [
   #CDS_MODELING_DATA_SOURCE,
   #CDS_MODELING_ASSOCIATION_TARGET
]
define root  view entity ZC_HEAD_MAN provider contract transactional_query
  as projection on ZI_HEAD_MAN
{
key Man,
key Banfn as RequestForQuotation,
purgrp,
Remarks,
Reason,
PropDate,
PreBy,
ItemText,
RepeatOrder,
Reference,
cancel,
purchaseordertype as PurchaseOrderType,
purchasingorganization as PurchasingOrganization,
//created_by ,
//created_on,
    _item : redirected to composition child ZC_ITEM_MAN
}
where cancel <> 'X' 
