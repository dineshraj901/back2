@AbapCatalog.sqlViewName: 'Z_JE'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Z_JE_MIRO'
@Metadata.ignorePropagatedAnnotations: true
define view Z_JE_MIRO as 
select from  I_OperationalAcctgDocItem as a
inner join I_JournalEntry as jh on jh.AccountingDocument = a.AccountingDocument
left outer join Z_JE_TAX as b 
            on a.AccountingDocument = b.AccountingDocument and a.TaxItemAcctgDocItemRef = b.TaxItemAcctgDocItemRef 
            and a.FiscalYear = b.FiscalYear
//            and a.AccountingDocumentItem = b.AccountingDocumentItem
//             and b.TransactionTypeDetermination = 'JIC'

left outer join Z_JE_TAX_S as c 
            on a.AccountingDocument = c.AccountingDocument and a.TaxItemAcctgDocItemRef = c.TaxItemAcctgDocItemRef 
            and a.FiscalYear = c.FiscalYear
            
left outer join Z_JE_TAX_I as d 
            on a.AccountingDocument = d.AccountingDocument  and a.TaxItemAcctgDocItemRef = d.TaxItemAcctgDocItemRef 
            and a.FiscalYear = d.FiscalYear 
            
left outer join Z_wit_taxA as e 
            on a.AccountingDocument = e.AccountingDocument   and a.TaxItemAcctgDocItemRef = e.TaxItemAcctgDocItemRef 
            and a.FiscalYear = e.FiscalYear                   

//left outer join I_OperationalAcctgDocItem as b 
//            on a.AccountingDocument = b.AccountingDocument and a.AccountingDocumentItem = b.AccountingDocumentItem
//             and b.TransactionTypeDetermination = 'JIC'
//
//left outer join I_OperationalAcctgDocItem as c 
//            on a.AccountingDocument = c.AccountingDocument  and a.AccountingDocumentItem = c.AccountingDocumentItem
//            and c.TransactionTypeDetermination = 'JIS'   
//            
//left outer join I_OperationalAcctgDocItem as d 
//            on a.AccountingDocument = d.AccountingDocument and a.AccountingDocumentItem = d.AccountingDocumentItem 
//            and d.TransactionTypeDetermination = 'JII'                     
//inner join I_AccountingDocumentJournal( P_Language: 'E' ) as b on a.AccountingDocument = b.AccountingDocument
{
    key a.AccountingDocument  ,
    a.AccountingDocumentType ,
    a.AccountingDocumentItem,
//    b.Ledger,
    a.TransactionTypeDetermination,
    a.PostingKey,
    a.AmountInTransactionCurrency,
    b.TransactionCurrency,
    b.AmountInTransactionCurrency as CGST,
    c.AmountInTransactionCurrency as SGST,
    d.AmountInTransactionCurrency as IGST,
    // need check below fields
    a.CashDiscountBaseAmount ,
    @Semantics: { amount : {currencyCode: 'TransactionCurrency'} }
    e.AmountInTransactionCurrency as WithholdingTaxAmount,
    a.TaxAmount,
    a.PaymentReference,
    a.PaymentMethod,
    left(jh.OriginalReferenceDocument,10) as MIRO,
    a.PurchasingDocument,
    a.PurchasingDocumentItem,
    //27.05.2026
    a.ClearingJournalEntry,
    a.ClearingItem
    
//    case when a.TransactionTypeDetermination = 'JIC' then a.AmountInTransactionCurrency end as CGST_Amount,
//    case when a.TransactionTypeDetermination = 'JIS' then a.AmountInTransactionCurrency end as SGST_Amount,
//    case when a.TransactionTypeDetermination = 'JII' then a.AmountInTransactionCurrency end as IGST_Amount
//    
    
    
    
}


where 
a.TransactionTypeDetermination = 'WRX'  and 
(a.AccountingDocumentType = 'RE' )
//or  a.AccountingDocumentType = 'KR')
//   b.Ledger = '0L'       
