@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'APPROVAL REPORT'
@Metadata.ignorePropagatedAnnotations: true

@ObjectModel.supportedCapabilities: [
  #CDS_MODELING_DATA_SOURCE,
  #CDS_MODELING_ASSOCIATION_TARGET
]

define view entity ZI_MAN_APPROVAL_RPT_N
  as select from zman_approval_i
{
  key man,
      //    cast( level_no as abap.int4 ) as last_level
      level_no
}
where
  status <> 'X'
and reject_ind <> 'X'
group by
  man,
  level_no
