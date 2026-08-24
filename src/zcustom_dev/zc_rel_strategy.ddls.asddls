@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'RELEASE Strategy APPROVD GET POST PROJECTION  VIEW ENTITY'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_rel_Strategy as projection on ZI_rel_Strategy
{
    key Man,
    key RfqNo,
    key PurGrp,
    key LevelNo,
    Status,
    ApprovedBy,
    ApprovedOn,
    ChangeOn,
    ChangeBy
}
