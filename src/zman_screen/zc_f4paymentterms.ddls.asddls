@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PROJECTION - F4 HELP FOR PAYMENT TERMS'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_F4PAYMENTTERMS as select from ZI_F4PAYMENTTERMS
{
    key Language,
    key PaymentTerms,
    PaymentTermsName,
    PaymentTermsDescription
}
