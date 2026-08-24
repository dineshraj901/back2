@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN APPROVAL HEADER'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_MAN_APP_H as select from zman_approval_h
composition [0..*] of ZI_MAN_APP_I as _item 
{
    key man as Man,
    key rfqno as Rfqno,
    key purchasinggroup as Purchasinggroup,
   key approval_no as approval_no,
    reject_ind as Reject_ind,
    reject_on,
    created_by ,
    created_on,
    _item
}
where reject_ind <> 'X'
