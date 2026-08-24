@AbapCatalog.sqlViewName: 'ZCLWIT'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'withholdingamount'
@Metadata.ignorePropagatedAnnotations: true
define view Z_CLWIT as 
select from I_OperationalAcctgDocItem as a
 //left outer join I_OperationalAcctgDocItem as b on b.ClearingJournalEntry = a.AccountingDocument
          //  and b.TransactionTypeDetermination = 'WIT' // and a.AccountingDocumentType = 'RE' 

{
  key a.ClearingJournalEntry  ,
  a.ClearingItem,
  a.AccountingDocument,
  a.AccountingDocumentItem,
  a.TransactionTypeDetermination,
 a.DebitCreditCode,
 //b.AccountingDocument as JENo,
 //b.AccountingDocumentItem as JEItem,
 //b.TransactionTypeDetermination as Type,
  
  a.AmountInTransactionCurrency as TDS,
  a.ClearingDate,
  a.PaymentReference,
  a.PaymentMethod as ModeofPayment
  
}

where a.AccountingDocumentType = 'RE'
and a.TransactionTypeDetermination = 'WIT'
and a.DebitCreditCode = 'H'
