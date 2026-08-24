@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'get the po which have resent po againt material'
@Metadata.ignorePropagatedAnnotations: true
//    define view entity zi_lastestpo as select distinct from  I_PurchaseOrderItemAPI01 as Item
//    inner join I_PurchaseOrderAPI01 as Header
//      on Item.PurchaseOrder = Header.PurchaseOrder
//      inner join zi_recent_material_po as _lastpo  
//      on  Item.Material = _lastpo.Material
//      and Header.PurchaseOrderDate = _lastpo.MaxPODate
//{
//    Header.PurchaseOrder,
//    Item.Material,
//    Item.DocumentCurrency,
//      @Semantics.amount.currencyCode: 'DocumentCurrency'
//    //Item.NetPriceAmount  as NetAmount
//    min( Item.NetPriceAmount ) as NetAmount
//  
//} where Header.PurchaseOrderDate <= $session.system_date
// group by Header.PurchaseOrder,
//         Item.Material,
//         Item.DocumentCurrency
//      //  /  Item.NetPriceAmount  
//         

define view entity zi_lastestpo 
  as select from I_PurchaseOrderItemAPI01 as Item
    inner join I_PurchaseOrderAPI01 as Header
      on Item.PurchaseOrder = Header.PurchaseOrder
    inner join zi_recent_material_po as _lastpo  
      on Item.Material = _lastpo.Material
     and Header.PurchaseOrderDate = _lastpo.MaxPODate
    inner join ZI_MININUM_PO_PRICE as MinData
      on Item.Material = MinData.Material
     and Item.NetPriceAmount = MinData.MinPrice
{
    key Header.PurchaseOrder,
    key Item.Material,
    Item.DocumentCurrency,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
    Item.NetPriceAmount as NetAmount
}
where Header.PurchaseOrderDate <= $session.system_date

     


