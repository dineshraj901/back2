@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'zi_recent_material_po'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_recent_material_po1 as select from I_PurchaseOrderItemAPI01 as Item
    inner join I_PurchaseOrderAPI01 as Header
      on Item.PurchaseOrder = Header.PurchaseOrder and Header.PurchasingProcessingStatus = '05'
   and   Item.PurchaseOrderItemCategory = '0'
  and Item.IsReturnsItem             is initial
  and Item.PurchasingDocumentDeletionCode is initial
{
     key Item.Material,
    max( Header.PurchaseOrderDate ) as MaxPODate
} 
group by Item.Material
