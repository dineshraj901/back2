@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 Help for Doc type'
@Metadata.allowExtensions: true
define view entity ZI_DOCTYPE
  as select from zdb_einv_resp
{
  key docno   as Docno,
      doctype as Doctype
}
