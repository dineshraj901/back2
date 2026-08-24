//@AbapCatalog.sqlViewName: ''
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 Help for Doc no'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_DOCNO as select from zdb_einv_resp
{
    key docno as Docno
}
