@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'interface view - F4 HELP FOR PAYMENT TERMS'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_F4PAYMENTTERMS as select from I_PaymentTermsText
{
    key Language,
    key PaymentTerms,
    PaymentTermsName,
    PaymentTermsDescription

} where Language = 'E'
