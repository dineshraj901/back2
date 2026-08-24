@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZTESTING_TMG'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_TESTING_TMG
  as select from ZTESTING_TMG
{
  key slno as Slno,
  name as Name,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  created_on as CreatedOn,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  change_on as ChangeOn,
  @Semantics.user.localInstanceLastChangedBy: true
  change_by as ChangeBy
}
