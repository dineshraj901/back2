@AbapCatalog.sqlViewName: 'Z_MIRO'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PO_Based_Supplier_Invoice'
@Metadata.ignorePropagatedAnnotations: true
define view Z_MIRO_Invoice
  as select from    I_SupplierInvoiceAPI01        as a
    inner join      I_SuplrInvcItemPurOrdRefAPI01 as b            on  a.SupplierInvoice = b.SupplierInvoice
                                                                  and a.FiscalYear      = b.FiscalYear
    left outer join I_SupplierInvoiceTaxAPI01     as _Suppliertax on  _Suppliertax.SupplierInvoice = a.SupplierInvoice
                                                                  and _Suppliertax.FiscalYear      = a.FiscalYear

{

  key a.SupplierInvoice                     as Invoice_No,
      a.AccountingDocumentType              as Doc_Type,
      a.InvoiceReference,
      a.SupplierInvoiceIDByInvcgParty,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      _Suppliertax.TaxBaseAmountInTransCrcy as InvoiceGrossAmount,
      @Semantics.currencyCode: true
      a.DocumentCurrency,
      a.DocumentDate,
      a.ExchangeRate,
      a.FiscalYear,
      b.PurchaseOrder,
      b.PurchaseOrderItem
}
