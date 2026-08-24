@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZNFA_RELEASE_STG'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_NFA_RELEASE_STG
  as select from ZNFA_RELEASE_STG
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
