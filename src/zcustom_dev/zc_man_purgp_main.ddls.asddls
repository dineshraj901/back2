@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZMAN_PURGP_MAIN'
}
@AccessControl.authorizationCheck: #MANDATORY
@Search.searchable: true

define root view entity ZC_MAN_PURGP_MAIN
  provider contract transactional_query
  as projection on ZR_MAN_PURGP_MAIN
  association [1..1] to ZR_MAN_PURGP_MAIN as _BaseEntity on $projection.Purchasinggroup = _BaseEntity.Purchasinggroup and $projection.UserID = _BaseEntity.Users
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
    @EndUserText.label: 'UserID'
  key Users  as  UserID,
  @EndUserText.label: 'level wise'
   level_wise,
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
