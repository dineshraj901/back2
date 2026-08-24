@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Requisition Item'
define view entity zc_item_testform 
  as projection on zi_formtesting
{
  key PurchaseRequisition,
  key PurchaseRequisitionItem,
      Material,
      _Product._Text[1:Language=$session.system_language].ProductName,
      MaterialGroup,
      PurchasingDocumentCategory,
      RequestedQuantity,
      BaseUnit,
      Plant,
      OrderedQuantity,
      CreationTime,
      Supplier,
      RequisitionerName,
      CreatedByUser,
      StorageLocation,
      _Header : redirected to parent ZC_HEADER_TESTFORM
}
