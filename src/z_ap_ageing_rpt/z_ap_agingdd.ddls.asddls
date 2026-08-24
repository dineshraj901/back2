@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'AP aging Data defintions(interface)'
@Metadata.ignorePropagatedAnnotations: true

// 05.06.2026 created by Govind
define root view entity Z_AP_AgingDD  
 as select from    I_OperationalAcctgDocItem  as a
    left outer join I_Supplier                 as b    on b.Supplier = a.Supplier
    left outer join I_GLAccount                as cust on  cust.GLAccount   = a.GLAccount
                                                       and cust.CompanyCode = a.CompanyCode

    left outer join I_GLAccountText            as c    on c.GLAccount = a.GLAccount

    left outer join I_JournalEntryItem         as _Jou on  _Jou.AccountingDocument = a.AccountingDocument
                                                       and _Jou.FiscalYear         = a.FiscalYear
                                                       and _Jou.CompanyCode        = a.CompanyCode
                                                       and _Jou.SourceLedger       = '2L'
                                                       and _Jou.LedgerGLLineItem   = '000002'

    left outer join I_EnterpriseProjectElement as d    on d.ProjectElement = _Jou.Project
 left outer join I_JournalEntry as JE on JE.AccountingDocument = a.AccountingDocument and JE.FiscalYear = a.FiscalYear
                                         and JE.CompanyCode = a.CompanyCode

{


  key a.AccountingDocument,
      a.Supplier ,
      b.SupplierFullName ,
      a.AccountingDocumentItem,
      a.GLAccount,
      a.FiscalYear,
      a.ProfitCenter,
      a.CompanyCode,
      c.GLAccountName,
       a.WBSElementInternalID,
      d.ProjectElement,
      //a.TransactionTypeDetermination,
      //a.DebitCreditCode,
      //a.ClearingJournalEntry,
      //a.ClearingDate,
      a.PostingDate,
      a.NetDueDate,
      a.DocumentDate,
      
      _Jou.ReferenceDocument as InvoiceReference,
      a.AccountingDocumentType,
      a.PaymentTerms,
      a.SpecialGLCode,
      a.DueCalculationBaseDate as BaselineDate,
      a.PurchasingDocument,


      a.CompanyCodeCurrency,
      a.TransactionCurrency,
      @Aggregation.default: #SUM
      @Semantics: { amount : {currencyCode: 'TransactionCurrency'} }
      a.AmountInTransactionCurrency,
      @Aggregation.default: #SUM
      @Semantics: { amount : {currencyCode: 'CompanyCodeCurrency'} }
      a.AmountInCompanyCodeCurrency,
      cast( a.AmountInCompanyCodeCurrency as abap.dec( 15, 2 ) ) as AmountInCC,
      @Aggregation.default: #SUM
      @EndUserText.label: 'Net Days'
      dats_days_between( a.NetDueDate,
                         $session.system_date )                  as NetDays,

      -- ── Not Due ─────────────────────────────────
      @Aggregation.default: #SUM
      @EndUserText.label: 'Not Due'
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
        when dats_days_between( a.NetDueDate,
                                $session.system_date ) < 0
        then a.AmountInCompanyCodeCurrency
        else cast( 0 as abap.curr(23,2) )
      end                                                        as NotDue,
//
//      -- ── 0-30 Days ───────────────────────────────
//      @Aggregation.default: #SUM
//      @EndUserText.label: '0-30 Days'
//      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//        when dats_days_between( a.NetDueDate,
//                                $session.system_date )
//             between 0 and 30
//        then a.AmountInCompanyCodeCurrency
//        else cast( 0 as abap.curr(23,2) )
//      end                                                        as Bucket0To30,
//
//      -- ── 31-45 Days ──────────────────────────────
//      @Aggregation.default: #SUM
//      @EndUserText.label: '31-45 Days'
//      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//        when dats_days_between( a.NetDueDate,
//                                $session.system_date )
//             between 31 and 45
//        then a.AmountInCompanyCodeCurrency
//        else cast( 0 as abap.curr(23,2) )
//      end                                                        as Bucket31To45,
//
//      -- ── 46-60 Days ──────────────────────────────
//      @Aggregation.default: #SUM
//      @EndUserText.label: '46-60 Days'
//      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//        when dats_days_between( a.NetDueDate,
//                                $session.system_date )
//             between 46 and 60
//        then a.AmountInCompanyCodeCurrency
//        else cast( 0 as abap.curr(23,2) )
//      end                                                        as Bucket46To60,
//
//      -- ── 61-90 Days ──────────────────────────────
//      @Aggregation.default: #SUM
//      @EndUserText.label: '61-90 Days'
//      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//        when dats_days_between( a.NetDueDate,
//                                $session.system_date )
//             between 61 and 90
//        then a.AmountInCompanyCodeCurrency
//        else cast( 0 as abap.curr(23,2) )
//      end                                                        as Bucket61To90,
//
//      -- ── 91-120 Days ─────────────────────────────
//      @Aggregation.default: #SUM
//      @EndUserText.label: '91-120 Days'
//      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//        when dats_days_between( a.NetDueDate,
//                                $session.system_date )
//             between 91 and 120
//        then a.AmountInCompanyCodeCurrency
//        else cast( 0 as abap.curr(23,2) )
//      end                                                        as Bucket91To120,
//
//      -- ── 121-180 Days ────────────────────────────
//      @Aggregation.default: #SUM
//      @EndUserText.label: '121-180 Days'
//      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//        when dats_days_between( a.NetDueDate,
//                                $session.system_date )
//             between 121 and 180
//        then a.AmountInCompanyCodeCurrency
//        else cast( 0 as abap.curr(23,2) )
//      end                                                        as Bucket121To180,
//
//      -- ── 181-360 Days ────────────────────────────
//      @Aggregation.default: #SUM
//      @EndUserText.label: '181-360 Days'
//      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//        when dats_days_between( a.NetDueDate,
//                                $session.system_date )
//             between 181 and 360
//        then a.AmountInCompanyCodeCurrency
//        else cast( 0 as abap.curr(23,2) )
//      end                                                        as Bucket181To360,
//
//      -- ── Above 360 Days ──────────────────────────
//      @Aggregation.default: #SUM
//      @EndUserText.label: 'Above 360 Days'
//      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//        when dats_days_between( a.NetDueDate,
//                                $session.system_date ) > 360
//        then a.AmountInCompanyCodeCurrency
//        else cast( 0 as abap.curr(23,2) )
//      end                                                        as BucketAbove360

// 16.05.2026      
      

-- ── 0-15 Days ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: '0-15 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       between 0 and 15
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_0_15Days,

-- ── 15-30 Days ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: '15-30 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       between 16 and 30
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_15_30Days,

-- ── 30-45 Days ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: '30-45 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       between 31 and 45
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_30_45Days,

-- ── 45-60 Days ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: '45-60 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       between 46 and 60
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_45_60Days,

-- ── 60-90 Days ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: '60-90 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       between 61 and 90
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_60_90Days,

-- ── 90-120 Days ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: '90-120 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       between 91 and 120
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_90_120Days,

-- ── 120-180 Days ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: '120-180 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       between 121 and 180
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_120_180Days,

-- ── 180-270 Days ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: '180-270 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       between 181 and 270
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_180_270Days,

-- ── 270-365 Days ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: '270-365 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       between 271 and 365
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_270_365Days,

-- ── 1-2 Years ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: '1-2 Years'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       between 366 and 730
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_1_2Years,

-- ── 2-3 Years ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: '2-3 Years'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       between 731 and 1095
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_2_3Years,

-- ── 3-5 Years ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: '3-5 Years'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       between 1096 and 1825
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_3_5Years,

-- ── Above 5 Years ────────────────────────────
@Aggregation.default: #SUM
@EndUserText.label: 'Above 5 Years'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
case
  when dats_days_between( a.NetDueDate,
                          $session.system_date )
       > 1825
  then a.AmountInCompanyCodeCurrency
  else cast( 0 as abap.curr(23,2) )
end as Bucket_Above5Years


}
where
       a.NetDueDate             <= $session.system_date
  and(
       a.AccountingDocumentType = 'KG'
    or a.AccountingDocumentType = 'KR'
    or a.AccountingDocumentType = 'KZ'    
    or a.AccountingDocumentType = 'RE'
    or a.AccountingDocumentType = 'DG'
    or a.AccountingDocumentType = 'RT'
    or a.AccountingDocumentType = 'UE'
  )

  and  a.ClearingDate           is initial
  and  a.Supplier               is not initial
//and a.DebitCreditCode   = 'S'
