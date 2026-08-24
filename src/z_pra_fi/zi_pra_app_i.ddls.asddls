@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PRA Approval Item'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PRA_APP_I
  as select from zpra_approval_i
  association to parent ZI_PRA_APP_H as _header on  $projection.PraRefNo        = _header.PraRefNo
                                                and $projection.Purchasinggroup = _header.Purchasinggroup
                                                and $projection.InvoiceNo       = _header.invoiceno    
                                                and $projection.ApprovalNo      = _header.ApprovalNo
{
  key zpra_approval_i.pra_ref_no      as PraRefNo,
  key zpra_approval_i.purchasinggroup as Purchasinggroup,
  key zpra_approval_i.level_no        as LevelNo,
  key zpra_approval_i.invoiceno       as InvoiceNo,
  key zpra_approval_i.approval_no     as ApprovalNo,
      zpra_approval_i.reject_ind      as RejectInd,
      zpra_approval_i.rej_remarks     as RejRemarks,
      zpra_approval_i.status          as Status,
      zpra_approval_i.approved_by     as ApprovedBy,
      zpra_approval_i.approvername    as Approvername,
      zpra_approval_i.approved_on     as ApprovedOn,
      zpra_approval_i.change_on       as ChangeOn,
      zpra_approval_i.change_by       as ChangeBy,
      zpra_approval_i.reject_on       as RejectOn,
      _header
}
