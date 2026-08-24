@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PRA Approval Header - PROJECTION VIEW'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_PRA_APP_H
  as projection on ZI_PRA_APP_H
{
  key PraRefNo,
  key Purchasinggroup,
  key InvoiceNo,
  key ApprovalNo,
      RejectInd,
      CreatedBy,
      CreatedOn,
      ChangeOn,
      ChangeBy,
      RejectOn,
      /* Associations */
      _item: redirected to composition child ZC_PRA_APP_I
}
