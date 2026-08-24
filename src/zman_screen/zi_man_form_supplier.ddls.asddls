@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN FORM SUPPLIER'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_MAN_FORM_SUPPLIER
  as select distinct from zman_master_item
  association to parent ZI_MAN_FORMS as _HEADER on  $projection.man   = _HEADER.Man
                                                and $projection.banfn = _HEADER.Banfn
{
  key man,
  key banfn,
  key supplier,
  key suppliername,
  quotation,

      _HEADER
}
