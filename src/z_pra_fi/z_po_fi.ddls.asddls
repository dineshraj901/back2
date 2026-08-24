@AbapCatalog.sqlViewName: 'Z_PO_DOCUMENT'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Z_PO_FI'
@Metadata.ignorePropagatedAnnotations: true
define view Z_PO_FI
  as select from    I_PurchaseOrderAPI01           as a
    inner join      I_PurchaseOrderItemAPI01       as b     on a.PurchaseOrder = b.PurchaseOrder
    left outer join I_PurOrdAccountAssignmentAPI01 as c     on  c.PurchaseOrder     = b.PurchaseOrder
                                                            and c.PurchaseOrderItem = b.PurchaseOrderItem
    left outer join I_Supplier                     as d     on d.Supplier = a.Supplier
    left outer join I_PurOrdItmPricingElementAPI01 as e     on  e.PurchaseOrder     = b.PurchaseOrder
                                                            and e.PurchaseOrderItem = b.PurchaseOrderItem
                                                            and e.ConditionType     = 'ZFIV'

    left outer join I_PurOrdItmPricingElementAPI01 as _Pack on  _Pack.PurchaseOrder     = b.PurchaseOrder
                                                            and _Pack.PurchaseOrderItem = b.PurchaseOrderItem
                                                            and _Pack.ConditionType     = 'ZFIP'

    left outer join I_PurOrdItmPricingElementAPI01 as f     on  f.PurchaseOrder     = b.PurchaseOrder
                                                            and f.PurchaseOrderItem = b.PurchaseOrderItem
                                                            and f.ConditionType     = 'ZDIV'

    left outer join I_PaymentTermsText             as PT    on  PT.PaymentTerms = a.PaymentTerms
                                                            and PT.Language     = 'E'
  // 08.06.2026
    left outer join I_PurOrdScheduleLineAPI01      as sch   on  sch.PurchaseOrder     = b.PurchaseOrder
                                                            and sch.PurchaseOrderItem = b.PurchaseOrderItem

  //left outer join I_StandardWBSElement_2  as d on d.CompanyCode = c.WBSElementInternalID_2

{
  key a.PurchaseOrder,
      a.PurchaseOrderDate,
      a.Supplier,
      d.SupplierName,
      b.PurchaseOrderItem,
      b.PurchaseOrderItemText,
      a.YY1_PROJECTNAME_PDH,
      @API.element.successor:    'WBSElementInternalID_2'
      c.WBSElementInternalID_2,
      a.PaymentTerms,
      PT.PaymentTermsName,
      PT.PaymentTermsDescription,

      @Semantics.amount.currencyCode: 'ConditionCurrency'
      e.ConditionAmount                          as Freight_Amount,
      e.ConditionRateValue                       as Freight_Rate,
      e.ConditionCurrency,

      @Semantics.amount.currencyCode: 'ConditionCurrency'
      _Pack.ConditionAmount                      as PackagingAmount,
      _Pack.ConditionRateValue                   as packagingRate,


      @Semantics.amount.currencyCode: 'ConditionCurrency'
      f.ConditionAmount                          as Basic_CD_A,
      f.ConditionRateValue                       as Basic_CD_R,

      //27.05.2026
      a.PurchaseOrderType,
      b.DownPaymentAmount,
      a.YY1_man_PDH,
      b.PurchasingDocumentDeletionCode,
      //08.06.2026
      a._PurchaseOrderTypeText.PurchasingDocumentTypeName,
      sch.ScheduleLineDeliveryDate,
      // 16.06.2026
      cast(b.OrderQuantity as abap.dec( 15, 2 )) as OrderQuantity


}

where
  b.PurchasingDocumentDeletionCode = ''
