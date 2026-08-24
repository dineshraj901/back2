@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZMAN_PURGP_MAIN'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_MAN_PURGP_MAIN
  as select from zman_purgp_main
{
  key purchasinggroup as Purchasinggroup,
  key users as Users,
  level_no as level_wise,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_on as CreatedOn,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  change_on as ChangeOn,
  @Semantics.user.localInstanceLastChangedBy: true
  change_by as ChangeBy
}
