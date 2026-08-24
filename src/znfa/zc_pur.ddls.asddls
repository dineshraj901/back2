@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption for Purchase Order'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_PUR
  provider contract transactional_query
  as projection on ZI_PUR
{
  key PurchaseOrder,
      CreationDate,
      PurchasingOrganization,
      PurchasingGroup,
      Supplier,
      SupplierName,
      PaymentTerms,
      NoteNumber,
      ManNumber
}
