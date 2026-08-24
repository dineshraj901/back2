@AbapCatalog.sqlViewName: 'Z_PRA'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Z_PRA_DD'
@Metadata.ignorePropagatedAnnotations: true
define view Z_PRA_DD
  as select from    Z_MIRO_Invoice       as a
    left outer join Z_MIGO_FI            as b               on  a.PurchaseOrder     = b.PurchaseOrder
                                                            and a.PurchaseOrderItem = b.PurchaseOrderItem
    left outer join Z_PO_FI              as c               on  a.PurchaseOrder     = c.PurchaseOrder
                                                            and a.PurchaseOrderItem = c.PurchaseOrderItem
    inner join      Z_JE_MIRO            as d               on  d.MIRO                   = a.Invoice_No
                                                            and d.PurchasingDocument     = a.PurchaseOrder
                                                            and d.PurchasingDocumentItem = a.PurchaseOrderItem
    left outer join I_PurchaseOrderAPI01 as _PurchaseHeader on _PurchaseHeader.PurchaseOrder = a.PurchaseOrder
    left outer join zman_master          as _ManMaster      on _PurchaseHeader.YY1_man_PDH = _ManMaster.man
    left outer join Z_Clrearing          as cl              on cl.JENo = d.AccountingDocument // and cl.JEItem = d.AccountingDocumentItem
    left outer join Z_CLWIT              as td              on td.AccountingDocument = d.AccountingDocument

  // 14.07.2026
    left outer join Z_JE_MIRO_Pay        as dd //on dd.AccountingDocument = d.AccountingDocument
                                                            on  dd.MIRO       = a.Invoice_No
                                                            and dd.FiscalYear = a.FiscalYear
  // and dd.PurchasingDocument     = a.PurchaseOrder
  // and dd.PurchasingDocumentItem = a.PurchaseOrderItem


{
  key a.Invoice_No                                                     as SupplierInvoice,
      @Semantics.currencyCode: true
      a.DocumentCurrency,
      a.InvoiceReference,
      a.SupplierInvoiceIDByInvcgParty,
      a.DocumentDate                                                   as SupplierInvDocDt,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      a.InvoiceGrossAmount,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      cast( a.ExchangeRate as abap.dec( 15, 5 ) )                      as ExchangeRate,
      a.FiscalYear,
      a.Doc_Type,
      //   ,a.PurchaseOrder as po ,a.PurchaseOrderItem as poitem,

      b.MaterialDocument,
      b.DocumentDate                                                   as MIGO_DocumentDate,

      c.PurchaseOrder,
      c.PurchaseOrderItem,
      c.PurchaseOrderItemText,
      c.PurchaseOrderDate,
      c.Supplier,
      c.SupplierName,
      //     @API.element.successor:    'WBSElementInternalID_2'
      c.WBSElementInternalID_2,
      c.YY1_PROJECTNAME_PDH,
      c.PaymentTerms,
      c.PaymentTermsName,
      c.PaymentTermsDescription,
      @Semantics.amount.currencyCode: 'ConditionCurrency'
      c.Basic_CD_A,
      @Semantics.amount.currencyCode: 'ConditionCurrency'
      c.Freight_Amount,
      c.ConditionCurrency,
      c.PackagingAmount,

      d.AccountingDocument,
      d.AccountingDocumentItem,
      d.AccountingDocumentType,
      d.CashDiscountBaseAmount,

      //      d.PaymentMethod,
      //      d.PaymentReference,
      //14.07.2026
      case when d.PaymentMethod <> '' then d.PaymentMethod
           when dd.PaymentMethod <> '' then dd.PaymentMethod end       as PaymentMethod,

      case when d.PaymentReference <> '' then d.PaymentReference
           when dd.PaymentReference <> '' then dd.PaymentReference end as PaymentReference,

      d.AmountInTransactionCurrency,
      d.TaxAmount,
      d.WithholdingTaxAmount,
      ////   , d.PurchasingDocument,d.PurchasingDocumentItem
      d.CGST,
      d.SGST,
      d.IGST,

      //27.05.2026
      //replace(
      //replace(
      //  b.BillOfLading,
      //  right( b.BillOfLading, 10 ), ''), '&', ''
      //)
      b.BillOfLading                                                   as LRNo,
      b.YY1_LRDate_Migo_MMI                                            as LRDate,
      b.YY1_LRDate_Migo_MMI                                            as ActualDate,
      c.PurchaseOrderType,
      c.DownPaymentAmount,
      c.YY1_man_PDH,
      _ManMaster.prop_date                                             as ManDate,
      cl.AmountPaid,
      cl.ClearingDate,
      cl.PaymentReference                                              as ClearingPaymentReference,
      cl.ModeofPayment,
      td.TDS,
      //08.06.2026
      c.PurchasingDocumentTypeName                                     as PurchaseOrderTypeName,
      c.ScheduleLineDeliveryDate,
      // 16.06.2026
      c.OrderQuantity,
      _PurchaseHeader.PurchasingGroup
}
