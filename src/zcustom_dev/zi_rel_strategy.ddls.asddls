@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'RELEASE Strategy APPROVD GET POST INTERFACE VIEW ENTITY'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_rel_Strategy as select from zman_rel_strateg
{
    key man as Man,
    key rfq_no as RfqNo,
    key pur_grp as PurGrp,
    key level_no as LevelNo,
    status as Status,
    approved_by as ApprovedBy,
    approved_on as ApprovedOn,
    change_on as ChangeOn,
    change_by as ChangeBy

}
