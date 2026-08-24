@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN REJECTION HISTORY'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_REJECTION_HISTORY
  as projection on ZI_REJECTION_HISTORY
{

  key man,
  key rfq_no      as rfqno,
      rejectind,
      rej_remarks as rejremarks,
      approved_by as approvedby,
      approvername,
      reject_on   as rejecton


}
