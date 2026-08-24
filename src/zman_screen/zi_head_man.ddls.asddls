@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN HEADER INTERFACE'
@Metadata.ignorePropagatedAnnotations: true
 @ObjectModel.supportedCapabilities: [
   #CDS_MODELING_DATA_SOURCE,
   #CDS_MODELING_ASSOCIATION_TARGET
]
define root view entity ZI_HEAD_MAN as select from zman_master
composition [0..*] of ZI_ITEM_MAN as _item 
{
key zman_master.man as Man,
key zman_master.banfn as Banfn,
  zman_master.purgrp as purgrp,
zman_master.remarks as Remarks,
zman_master.reason as Reason,
zman_master.prop_date as PropDate,
zman_master.pre_by as PreBy,
zman_master.item_text as ItemText,
zman_master.repeat_order as RepeatOrder,
zman_master.reference as Reference,
zman_master.purchaseordertype as purchaseordertype,
zman_master.purchasingorganization as purchasingorganization,
//created_by ,
//created_on ,

cancel,
    _item // Make association public
}
