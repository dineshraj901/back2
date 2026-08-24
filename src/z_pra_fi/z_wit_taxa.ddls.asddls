@AbapCatalog.sqlViewName: 'Z_WIT'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Z_wit_taxA'
@Metadata.ignorePropagatedAnnotations: true
define view Z_wit_taxA as select from I_OperationalAcctgDocItem as a
{
    key a.AccountingDocument,
    key a.AccountingDocumentItem,
    a.TransactionTypeDetermination,
    a.TransactionCurrency,
    a.AmountInTransactionCurrency,
    a.WithholdingTaxAmount,
    a.TaxItemAcctgDocItemRef,
    a.FiscalYear,
    a.CompanyCode
}

where a.TransactionTypeDetermination = 'WIT' 
