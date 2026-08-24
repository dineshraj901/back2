@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'GET THE RequestForQuotation DETAILS'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_REQGET
  as select  from I_RfqItem_Api01 as _REQITEM

  /* RFQ Header */
  left outer join I_Requestforquotation_Api01 as _REQQUO
    on _REQITEM.RequestForQuotation = _REQQUO.RequestForQuotation

  /* RFQ Bidder */
  left outer join I_RfqBidder_Api01 as _REQBIDDER
    on _REQITEM.RequestForQuotation = _REQBIDDER.RequestForQuotation
    
      /* Supplier (Business Partner) */
  left outer join I_Supplier as _SUPPLIER
    on _REQBIDDER.Supplier = _SUPPLIER.Supplier

  /* Purchase Requisition Account Assignment */
  left outer join I_PurReqnAcctAssgmtAPI01 as _purreq
    on  _REQITEM.PurchaseRequisition     = _purreq.PurchaseRequisition
    and _REQITEM.PurchaseRequisitionItem = _purreq.PurchaseRequisitionItem

  /* WBS Element*/
   left outer join  I_EntProjWrkBrkdwnStrucElmntVH as _WBSElement
    on _purreq.WBSElement = _WBSElement.ProjectElement
    
    /*MATERIAL DESC */
   left outer join  I_ProductText as _DESC
    on  _REQITEM.Material = _DESC.Product
    
       left outer join  I_PurchaseRequisitionItemAPI01 as _puritem
    on  _REQITEM.PurchaseRequisition = _puritem.PurchaseRequisition
     and _REQITEM.PurchaseRequisitionItem = _puritem.PurchaseRequisitionItem
       left outer join  zi_lastestpo as _recentpo
    on  _REQITEM.Material = _recentpo.Material
    left outer join zi_supplierquo as _suppquo on  //SUPPLIERQUOTATION
     _REQBIDDER.Supplier = _suppquo.Supplier and _REQBIDDER.RequestForQuotation = _suppquo.RequestForQuotation
      and _REQITEM.Material = _suppquo.Material and  _REQITEM.RequestForQuotationItem = _suppquo.SupplierQuotationItem
{
  /* Keys */
  key _REQITEM.RequestForQuotation,
  key _REQITEM.RequestForQuotationItem,

  /* RFQ Item fields */
  _REQITEM.Material,
  _DESC.ProductName,
  _REQITEM.Plant,
  _REQITEM.ManualDeliveryAddressID,
  _REQITEM.ReferenceDeliveryAddressID,
  _REQITEM.IncotermsClassification,
  _REQITEM.IncotermsTransferLocation,
  _REQITEM.IncotermsLocation1,
  _REQITEM.IncotermsLocation2,
  _REQITEM.OrderQuantityUnit,
  _REQITEM.OrderItemQtyToBaseQtyNmrtr,
  _REQITEM.OrderItemQtyToBaseQtyDnmntr,
  _REQITEM.BaseUnit,
  _REQITEM.PurchaseRequisition,
  _REQITEM.PurchaseRequisitionItem,
  _REQBIDDER.Supplier,
  _SUPPLIER.SupplierFullName,
cast( _purreq.WBSElement as abap.char(24) ) as WBSElement,
    _REQQUO.DocumentCurrency,
   @Semantics.quantity.unitOfMeasure: 'BaseUnit'
   _puritem.RequestedQuantity as QUANTITY,
  _WBSElement.Project,
  _WBSElement.ProjectDescription,
  @Semantics.amount.currencyCode: 'DocumentCurrency'
 _REQQUO.TargetAmount as AMOUNT,
 _recentpo.PurchaseOrder, 
  @Semantics.amount.currencyCode: 'DocumentCurrency'
 _recentpo.NetAmount as poamount,
 _suppquo.SupplierQuotation,
   @Semantics.amount.currencyCode: 'DocumentCurrency'
 _suppquo.NetAmount,
 _recentpo.DocumentCurrency as CURR,
 _purreq.PurchasingGroup as purgrp
 

 
 

} group by _REQITEM.RequestForQuotation,
        _REQITEM.RequestForQuotationItem,

  /* RFQ Item fields */
  _REQITEM.Material,
  _DESC.ProductName,
  _REQITEM.Plant,
  _REQITEM.ManualDeliveryAddressID,
  _REQITEM.ReferenceDeliveryAddressID,
  _REQITEM.IncotermsClassification,
  _REQITEM.IncotermsTransferLocation,
  _REQITEM.IncotermsLocation1,
  _REQITEM.IncotermsLocation2,
  _REQITEM.OrderQuantityUnit,
  _REQITEM.OrderItemQtyToBaseQtyNmrtr,
  _REQITEM.OrderItemQtyToBaseQtyDnmntr,
  _REQITEM.BaseUnit,
  _REQITEM.PurchaseRequisition,
  _REQITEM.PurchaseRequisitionItem,
  _REQBIDDER.Supplier,
  _SUPPLIER.SupplierFullName,
 _REQQUO.DocumentCurrency,
_purreq.WBSElement ,
 _WBSElement.Project,
  _WBSElement.ProjectDescription,
  _REQQUO.TargetAmount,
  _puritem.RequestedQuantity,
  _recentpo.PurchaseOrder,
  _recentpo.NetAmount ,
  
  _recentpo.DocumentCurrency ,
  _suppquo.SupplierQuotation,
  _suppquo.NetAmount,
 _purreq.PurchasingGroup
