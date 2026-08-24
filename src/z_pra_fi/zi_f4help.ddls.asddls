@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 Help for PRA'
@Metadata.ignorePropagatedAnnotations: true

define root view entity ZI_F4HELP
  as select from    I_SupplierInvoiceAPI01        as a
    inner join      I_SuplrInvcItemPurOrdRefAPI01 as b on a.SupplierInvoice = b.SupplierInvoice
    left outer join zpratable                     as c on a.SupplierInvoice = c.pradocno
{
  key a.SupplierInvoice as Invoice_No,
      c.pra_ref_no
}

//define root view entity ZI_F4HELP
//  as select from    I_SupplierInvoiceAPI01 as a
//    left outer join zpratable              as b on a.SupplierInvoice = b.pradocno
//{
//
//  key a.SupplierInvoice as Invoice_No,
//      b.pra_ref_no
//
//}
