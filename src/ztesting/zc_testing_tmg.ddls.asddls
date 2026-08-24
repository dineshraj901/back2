@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZTESTING_TMG'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_TESTING_TMG
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_TESTING_TMG
  association [1..1] to ZR_TESTING_TMG as _BaseEntity on $projection.SLNO = _BaseEntity.SLNO
{
  key Slno,
  Name,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  CreatedOn,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  ChangeOn,
  @Semantics: {
    User.Localinstancelastchangedby: true
  }
  ChangeBy,
  _BaseEntity
}
