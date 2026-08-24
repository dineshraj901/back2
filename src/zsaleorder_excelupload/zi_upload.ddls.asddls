@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TESTING UPLOAD'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_UPLOAD as select from ztesting_tmg
{
    key slno as Slno,
    name as Name,
    created_by as CreatedBy,
    created_on as CreatedOn,
    change_on as ChangeOn,
    change_by as ChangeBy
}
