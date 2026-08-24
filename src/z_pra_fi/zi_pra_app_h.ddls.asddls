@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PRA Approval Header'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PRA_APP_H
  as select from    zpra_approval_h as a
    left outer join zpratable       as b on a.pra_ref_no = b.pra_ref_no
  composition [0..*] of ZI_PRA_APP_I as _item
{

  key a.pra_ref_no      as PraRefNo,
  key a.purchasinggroup as Purchasinggroup,
  key a.invoiceno       as InvoiceNo,
  key a.approval_no     as ApprovalNo,
      a.reject_ind      as RejectInd,
      a.created_by      as CreatedBy,
      a.created_on      as CreatedOn,
      a.change_on       as ChangeOn,
      a.change_by       as ChangeBy,
      a.reject_on       as RejectOn,
      b.pracancel,
      _item
}
where
      a.reject_ind <> 'X'
  and b.pracancel  <> 'X'
