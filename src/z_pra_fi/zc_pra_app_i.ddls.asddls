@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PRA Approval Item - PROJECTION VIEW'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_PRA_APP_I
  as projection on ZI_PRA_APP_I
{
  key PraRefNo,
  key Purchasinggroup,
  key LevelNo,
  key InvoiceNo,
  key ApprovalNo,
      RejectInd,
      RejRemarks,
      Status,
      ApprovedBy,
      Approvername,
      ApprovedOn,
      ChangeOn,
      ChangeBy,
      RejectOn,
      /* Associations */
      _header : redirected to parent ZC_PRA_APP_H

}
