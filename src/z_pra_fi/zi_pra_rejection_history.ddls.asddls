@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Rejection History Interface'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PRA_REJECTION_HISTORY
  as select from    zpra_approval_i as a
{

  key pra_ref_no      as PraRefNo,
  key purchasinggroup as Purchasinggroup,
  key level_no        as LevelNo,
  key invoiceno       as Invoiceno,
  key approval_no     as ApprovalNo,
      reject_ind      as RejectInd,
      rej_remarks     as RejRemarks,
      status          as Status,
      approved_by     as ApprovedBy,
      approvername    as Approvername,
      approved_on     as ApprovedOn,
      change_on       as ChangeOn,
      change_by       as ChangeBy,
      reject_on       as RejectOn
}
where
      a.reject_ind =  'X'
