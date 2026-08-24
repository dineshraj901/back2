    @AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'GET RFQ DATA FOR MAN SCREEN'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_GETDATA provider contract transactional_query as  projection  on  ZI_GETDATA
{
  key RequestForQuotation,
  key RequestForQuotationItem,
  Material,
  ProductName,
  Plant,
  ManualDeliveryAddressID,
  ReferenceDeliveryAddressID,
  IncotermsClassification,
  IncotermsTransferLocation,
  IncotermsLocation1,
  IncotermsLocation2,
  OrderQuantityUnit,
  OrderItemQtyToBaseQtyNmrtr,
  OrderItemQtyToBaseQtyDnmntr,
  BaseUnit,
  PurchaseRequisition,
  PurchaseRequisitionItem,
  Supplier,
  SupplierFullName,
  WBSElement,
  Project,
  
  ProjectDescription,
  DocumentCurrency,
   @Semantics.amount.currencyCode: 'DocumentCurrency'
  AMOUNT,
     @Semantics.quantity.unitOfMeasure: 'BaseUnit'
  QUANTITY as Quantity,
     @Semantics.amount.currencyCode: 'DocumentCurrency'
  poamount,
  
  PurchaseOrder,
  
  SupplierQuotation,
   @Semantics.amount.currencyCode: 'DocumentCurrency'
  NetAmount,
  CURR,
  purgrp,
  PaymentTerms,
  PaymentTermsDescription,
    @Semantics.amount.currencyCode: 'DocumentCurrency'
  baseamount,
  SUPPCURR,
 PurchaseOrderType,
PurchasingOrganization,
 AccountAssignmentCategory
   
    /* Associations */
}
