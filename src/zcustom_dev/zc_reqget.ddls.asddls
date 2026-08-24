@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN REQ PROJECTION VIEW'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_REQGET provider contract transactional_query as  projection  on  ZI_REQGET 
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
  purgrp
  
 
   
    /* Associations */
}
