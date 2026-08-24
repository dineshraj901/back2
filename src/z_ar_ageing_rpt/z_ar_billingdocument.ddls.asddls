@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Billing document'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z_AR_Billingdocument as 

select distinct  from I_BillingDocumentItem as a
left outer join I_BillingDocument as b on a.BillingDocument = b.BillingDocument
{
    key  a.BillingDocument,
    a.SalesDocument,
    b.AccountingDocument,
    b.FiscalYear
}
