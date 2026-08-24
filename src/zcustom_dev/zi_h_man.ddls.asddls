@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN HEADER TABLE - CDS INTERFACE VIEW'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_H_MAN as select from zman_master
composition [0..*] of ZI_I_MAN as _item 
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
cancel,
    _item // Make association public
}
