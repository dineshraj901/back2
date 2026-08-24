@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZPRA_APPROVAL'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_PRA_APPROVAL
  provider contract transactional_query
  as projection on ZR_PRA_APPROVAL
  association [1..1] to ZR_PRA_APPROVAL as _BaseEntity on  $projection.Purchasinggroup = _BaseEntity.Purchasinggroup
                                                       and $projection.Users           = _BaseEntity.Users
                                                       and $projection.LevelNo         = _BaseEntity.LevelNo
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
  key Users,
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
