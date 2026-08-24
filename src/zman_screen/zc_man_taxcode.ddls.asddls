@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZMAN_TAXCODE'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_MAN_TAXCODE
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_MAN_TAXCODE
  association [1..1] to ZR_MAN_TAXCODE as _BaseEntity on $projection.TAXCODE = _BaseEntity.TAXCODE
{
  key Taxcode,
  Taxcodename,
  Percentage,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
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
