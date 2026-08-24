@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZMAN_TAXCODE'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_MAN_TAXCODE
  as select from ZMAN_TAXCODE
{
  key taxcode as Taxcode,
  taxcodename as Taxcodename,
  percentage as Percentage,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_on as CreatedOn,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  change_on as ChangeOn,
  @Semantics.user.localInstanceLastChangedBy: true
  change_by as ChangeBy
}
