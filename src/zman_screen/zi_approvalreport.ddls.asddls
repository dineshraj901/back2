@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'APPROVAL REPORT'
@Metadata.ignorePropagatedAnnotations: true

 @ObjectModel.supportedCapabilities: [
   #CDS_MODELING_DATA_SOURCE,
   #CDS_MODELING_ASSOCIATION_TARGET
]

define root view entity ZI_APPROVALREPORT as select from zman_approval_i as _header
inner join zi_manapprovalcount as  _count  on _header.approved_by = _count.approved_by
and  _header.purchasinggroup = _count.purchasinggroup and _header.status is initial
{
    key _header.man as Man,
    key _header.rfq_no as RfqNo,
    key _header.level_no as LevelNo,
    _header.status as Status,
   _header.approved_by as ApprovedBy,
    _header.approvername as Approvername,
    _header.purchasinggroup as Purchasinggroup,
    _header.approved_on as ApprovedOn,
    _header.change_on as ChangeOn,
    _header.change_by as ChangeBy,
    _count.TotalCount 
} where _header.status is initial 


//" where approved_by = $session.user and
