@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'payment refernce field getting'
@Metadata.ignorePropagatedAnnotations: true

// 14.07.2026
define view entity Z_JE_MIRO_Pay 
as select from  I_OperationalAcctgDocItem as a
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
            
{
    key a.AccountingDocument  ,
    a.AccountingDocumentType ,
    a.AccountingDocumentItem,
    a.PaymentReference,
    a.PaymentMethod,
    left(jh.OriginalReferenceDocument,10) as MIRO,
    a.PurchasingDocument,
    a.PurchasingDocumentItem  ,
    a.TransactionTypeDetermination,
    a.FiscalYear
}


where 
a.TransactionTypeDetermination = 'KBS'  and 
(a.AccountingDocumentType = 'RE' )

and a.ClearingJournalEntry <> ''
                   
