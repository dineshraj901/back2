@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZAPPROVAL_MAIN'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_APPROVAL_MAIN
  provider contract transactional_query
  as projection on ZR_APPROVAL_MAIN
  association [1..1] to ZR_APPROVAL_MAIN as _BaseEntity on $projection.Purchasinggroup = _BaseEntity.Purchasinggroup and 
  $projection.UserID = _BaseEntity.Users and $projection.LevelNo = _BaseEntity.LevelNo
{
  @Search.defaultSearchElement: true
     @Search.fuzzinessThreshold: 0.7
  @Consumption.valueHelpDefinition: [ {
    entity: {
      name: 'I_PurchasingGroup',
      element: 'PurchasingGroup' } 
      } ]

  key Purchasinggroup,
        @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.7
  @Consumption.valueHelpDefinition: [ {
    entity: {
      name: 'I_BusinessUser',
      element: 'UserID' } 
      } ]
  key Users as UserID,
  key LevelNo,
  UserName,
  @Semantics: {
    user.createdBy: true
  }
  CreatedBy,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  CreatedOn,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  ChangeOn,
  @Semantics: {
    user.localInstanceLastChangedBy: true
  }
  ChangeBy,
  _BaseEntity
}
