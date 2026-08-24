@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZPRA_APPROVAL'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_PRA_APPROVAL
  as select from ZPRA_APPROVAL
{
  key purchasinggroup as Purchasinggroup,
  key users as Users,
  key level_no as LevelNo,
  user_name as UserName,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_on as CreatedOn,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  change_on as ChangeOn,
  @Semantics.user.localInstanceLastChangedBy: true
  change_by as ChangeBy
}
