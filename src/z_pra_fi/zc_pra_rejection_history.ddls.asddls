@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for PRA Rejection'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_PRA_REJECTION_HISTORY
  as projection on ZI_PRA_REJECTION_HISTORY
{
  key PraRefNo,
  key Purchasinggroup,
  key LevelNo,
  key Invoiceno,
  key ApprovalNo,
      RejectInd,
      RejRemarks,
      Status,
      ApprovedBy,
      Approvername,
      ApprovedOn,
      ChangeOn,
      ChangeBy,
      RejectOn
}
