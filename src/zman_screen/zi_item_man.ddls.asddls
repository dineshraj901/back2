@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN ITEM INTERFACE'
@Metadata.ignorePropagatedAnnotations: true
 @ObjectModel.supportedCapabilities: [
   #CDS_MODELING_DATA_SOURCE,
   #CDS_MODELING_ASSOCIATION_TARGET
]
define view entity ZI_ITEM_MAN as select from zman_master_item
association to parent ZI_HEAD_MAN as _HEADER on $projection.Man = _HEADER.Man and
                                             $projection.Banfn = _HEADER.Banfn
  
{
key zman_master_item.man as Man,
key zman_master_item.banfn as Banfn,
key zman_master_item.rfqitem as Rfqitem,
zman_master_item.quotation as quotation ,
zman_master_item.plant as Plant,
zman_master_item.baseunit as Baseunit,
zman_master_item.matnr as Matnr,
zman_master_item.productname as Productname,
zman_master_item.project as Project,
zman_master_item.projectdescription as Projectdescription,
zman_master_item.purchase_requisition as PurchaseRequisition,
zman_master_item.purchase_requisition_item as PurchaseRequisitionItem,
zman_master_item.wbs_element as WbsElement,
zman_master_item.last_po_no as LastPoNo,
zman_master_item.old_po_price as OldPoPrice,
zman_master_item.supplier as Supplier,
zman_master_item.suppliername as Suppliername,
zman_master_item.targetamount as Targetamount,
zman_master_item.final_rate as FinalRate,
zman_master_item.quantity as Quantity,
zman_master_item.netamount as Netamount,
zman_master_item.deviation as Deviation,
zman_master_item.qc_variation as QcVariation,
zman_master_item.approved_vendor as ApprovedVendor,
zman_master_item.client_approved_vendor as ClientApprovedVendor,
zman_master_item.delivery_required_date as DeliveryRequiredDate,
zman_master_item.delivery_offered_date as DeliveryOfferedDate,
zman_master_item.offer_validity_date as OfferValidityDate,
zman_master_item.liquideted_damages as LiquidetedDamages,
zman_master_item.guarantee_warranty_period as GuaranteeWarrantyPeriod,
zman_master_item.price_variation as PriceVariation,
zman_master_item.supplier_code as SupplierCode,
zman_master_item.supplier_des as SupplierDes,
zman_master_item.amount as Amount,
zman_master_item.supplier_rate_unit as SupplierRateUnit,
zman_master_item.recommened as Recommened,
zman_master_item.paymentterms as PaymentTerms,
zman_master_item.paymenttermsdesc as PaymentTermsDescription,
zman_master_item.taxcode as TaxCode,
zman_master_item.taxcodedescription as TaxCodeDescription,
zman_master_item.taxamount as TaxAmount,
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
  zman_master_item.accountassignmentcategory as  accountassignmentcategory,    
  zman_master_item.suppcurr as SUPPCURR, 
//  created_by ,
//  created_on,
     _HEADER
     
     }
