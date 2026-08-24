@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN ITEM CDS- PROJECTION  VIEW'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_I_MAN as projection on ZI_I_MAN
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
baseamount,
               /* Associations */
               _HEADER : redirected to parent ZC_H_MAN
    
    
 
}


