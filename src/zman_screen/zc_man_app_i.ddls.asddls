@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN APPROVAL ITEM- PROJECTION VIEW'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_MAN_APP_i
  as projection on ZI_MAN_APP_I
{
  key Man,
  key RfqNo,
  key Purchasinggroup,
  key LevelNo,
  key approval_no,
  Reject_ind ,
  Rejremarks,
      Status,
    ApprovedBy,
    ApproverName,
      ApprovedOn,
      ChangeOn,
      ChangeBy,
      reject_on,
      /* Associations */
      _HEADER : redirected to parent ZC_MAN_APP_H
}
