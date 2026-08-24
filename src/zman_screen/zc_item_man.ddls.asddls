@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN ITEM PROJECTION VIEW'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZC_ITEM_MAN as projection on ZI_ITEM_MAN
{
key Man,
key Banfn as RequestForQuotation,
key Rfqitem,
quotation,
Plant,
Baseunit,
Matnr,
Productname,
Project,
Projectdescription,
PurchaseRequisition,
PurchaseRequisitionItem,
WbsElement,
LastPoNo,
OldPoPrice,
Supplier,
Suppliername,
Targetamount,
FinalRate,
Quantity,
Netamount,
Deviation,
QcVariation,
ApprovedVendor,
ClientApprovedVendor,
DeliveryRequiredDate,
DeliveryOfferedDate,
OfferValidityDate,
LiquidetedDamages,
GuaranteeWarrantyPeriod,
PriceVariation,
SupplierCode,
SupplierDes,
Amount,
SupplierRateUnit,
Recommened,
TaxAmount,
TaxCode,
TaxCodeDescription,
 PaymentTerms,
 PaymentTermsDescription,
  discount_val ,             
  discount_per ,            
  packing_val   ,            
  packing_per    ,           
  freight_val ,              
  freight_per ,              
  freight_qty ,              
  testing_val ,              
  inspection_val,            
  docchar_val,               
  loading_val ,              
  loading_per ,              
  cutting_val ,              
  cutting_per ,              
  weighment_per,             
  weighment_val ,            
  other_charges ,            
accountassignmentcategory as AccountAssignmentCategory,
 SUPPCURR,
//created_by ,
//created_on,


               /* Associations */
               _HEADER : redirected to parent ZC_HEAD_MAN
    
    
 
}


