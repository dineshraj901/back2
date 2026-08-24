@AbapCatalog.sqlViewName: 'ZGET'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'check'
@Metadata.ignorePropagatedAnnotations: true
define view ztesting_cehck as select from I_Plant as _header
left outer join I_OrganizationAddress as _address on _header.AddressID = _address.AddressID
{
    key Plant,
    PlantName,

    _header.AddressID,
    _address.AddresseeFullName,
    _address.CityName

}
