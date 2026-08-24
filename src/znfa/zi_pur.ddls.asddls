@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order Interface'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PUR
  as select from    I_PurchaseOrderAPI01 as _A
    inner join      I_Supplier           as _B  on _A.Supplier = _B.Supplier
    left outer join znfa_header          as Nfa on Nfa.purchasedoc = _A.PurchaseOrder
  //composition of target_data_source_name as _association_name
{
  key _A.PurchaseOrder,
      _A.CreationDate,
      _A.PurchasingOrganization,
      _A.PurchasingGroup,
      _A.Supplier,
      _B.SupplierName,
      _A.PaymentTerms,
      _A.YY1_man_PDH as ManNumber,
      Nfa.nfa        as NoteNumber
      // _association_name // Make association public
}
