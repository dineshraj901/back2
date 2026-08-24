@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'recent po material and date'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_recent_material_po as select from I_PurchaseOrderItemAPI01 as Item
    inner join I_PurchaseOrderAPI01 as Header
      on Item.PurchaseOrder = Header.PurchaseOrder
{
     key Item.Material,
    max( Header.PurchaseOrderDate ) as MaxPODate
} group by Item.Material
