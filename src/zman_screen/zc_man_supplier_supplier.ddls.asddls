@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN FORM SUPPLIER'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_MAN_SUPPLIER_SUPPLIER
  // provider contract transactional_query
  as projection on ZI_MAN_FORM_SUPPLIER
{
  key man,
  key banfn,
  key supplier,
  key suppliername,
  quotation,
      /* Associations */
      _HEADER : redirected to parent ZC_MAN_FORMS
}
