@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'APPROVAL REPORT'
@Metadata.ignorePropagatedAnnotations: true

 @ObjectModel.supportedCapabilities: [
   #CDS_MODELING_DATA_SOURCE,
   #CDS_MODELING_ASSOCIATION_TARGET
]

//define root view entity ZI_APPROVAL_RPT as select from zman_approval_i as _header
//inner join zi_manapprovalcount as  _count  on _header.approved_by = _count.approved_by
//and  _header.purchasinggroup = _count.purchasinggroup and _header.status is initial
//{
//    key _header.man as Man,
//    key _header.rfq_no as RfqNo,
//    key _header.level_no as LevelNo,
//    _header.status as Status,
//   _header.approved_by as ApprovedBy,
//    _header.approvername as Approvername,
//    _header.purchasinggroup as Purchasinggroup,
//    _header.approved_on as ApprovedOn,
//    _header.change_on as ChangeOn,
//    _header.change_by as ChangeBy,
//    _count.TotalCount 
//} where _header.status is initial 


define root view entity ZI_APPROVAL_RPT

  as select from zapproval_main as _main

  left outer join zman_approval_i as _item
    on  _main.purchasinggroup = _item.purchasinggroup
    and _main.level_no        = _item.level_no
    and _main.users           = _item.approved_by
{
    key _item.man             as Man,
    key _item.rfq_no          as RfqNo,

    key _main.level_no        as LevelNo,

    _main.users               as ApprovedBy,
    _main.user_name           as Approvername,
    _main.purchasinggroup     as Purchasinggroup,

    _item.status              as Status,
    _item.approved_on         as ApprovedOn
    
}       
