@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN REJECTION HISTORY'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_REJECTION_HISTORY
  as select from zman_approval_i
{
  key man,
  key rfq_no,
      cast(reject_ind as abap.char(1)  ) as rejectind ,
      rej_remarks,
      approved_by ,
      approvername,
      reject_on 
}
where
  reject_ind = 'X'
