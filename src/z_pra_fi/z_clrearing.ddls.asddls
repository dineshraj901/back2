@AbapCatalog.sqlViewName: 'ZCLREARINGAMOUNT'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Clrearing Amoutn get from JE'
@Metadata.ignorePropagatedAnnotations: true
define view Z_Clrearing as
 select from I_OperationalAcctgDocItem as a
 left outer join I_OperationalAcctgDocItem as b on b.ClearingJournalEntry = a.AccountingDocument
            and b.TransactionTypeDetermination = 'KBS' // and a.AccountingDocumentType = 'RE' 

{
  key a.ClearingJournalEntry  ,
  a.ClearingItem,
  a.AccountingDocument,
  a.AccountingDocumentItem,
  a.TransactionTypeDetermination,
 a.DebitCreditCode,
 b.AccountingDocument as JENo,
 b.AccountingDocumentItem as JEItem,
 b.TransactionTypeDetermination as Type,
  
  a.AmountInTransactionCurrency as AmountPaid,
  a.ClearingDate,
  a.PaymentReference,
  a.PaymentMethod as ModeofPayment
  
}

where a.AccountingDocumentType = 'KZ'
//and a.TransactionTypeDetermination = ''
and a.DebitCreditCode = 'S'

