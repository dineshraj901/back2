@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN APPROVAL HEADER- PROJECTION VIEW'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_MAN_APP_H as projection on ZI_MAN_APP_H
{
    key Man,
    key Rfqno,
    key Purchasinggroup,
   key approval_no,
    Reject_ind,
    reject_on,
 
    /* Associations */
    _item : redirected to composition child  ZC_MAN_APP_i
}
