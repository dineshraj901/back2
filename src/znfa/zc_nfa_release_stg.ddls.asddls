@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZNFA_RELEASE_STG'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_NFA_RELEASE_STG
  provider contract transactional_query
  as projection on ZR_NFA_RELEASE_STG
  association [1..1] to ZR_NFA_RELEASE_STG as _BaseEntity on $projection.Purchasinggroup = _BaseEntity.Purchasinggroup and $projection.Users = _BaseEntity.Users and $projection.LevelNo = _BaseEntity.LevelNo
{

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
  @EndUserText.label: 'USERID'
  key Users,
  
   @EndUserText.label: 'level wise'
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
