@AbapCatalog.sqlViewName: 'Z_JE_TAXS_I'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Z_JE_TAX_I'
@Metadata.ignorePropagatedAnnotations: true
define view Z_JE_TAX_I as select from I_OperationalAcctgDocItem as a
{
    key a.AccountingDocument,
    key a.AccountingDocumentItem,
    a.TransactionTypeDetermination,
    a.TransactionCurrency,
    a.AmountInTransactionCurrency,
    a.TaxItemAcctgDocItemRef,
    a.FiscalYear,
    a.CompanyCode
}

where a.TransactionTypeDetermination = 'JII' 
