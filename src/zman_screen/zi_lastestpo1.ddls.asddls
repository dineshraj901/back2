@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'zi_lastestpo'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_lastestpo1 as select from I_PurchaseOrderItemAPI01 as Item
    inner join I_PurchaseOrderAPI01 as Header
      on Item.PurchaseOrder = Header.PurchaseOrder and Header.PurchasingProcessingStatus = '05'
      
 and     Item.PurchaseOrderItemCategory = '0'
  and Item.IsReturnsItem             is initial
  and Item.PurchasingDocumentDeletionCode is initial
    inner join zi_recent_material_po1 as _lastpo  
      on Item.Material = _lastpo.Material
     and Header.PurchaseOrderDate = _lastpo.MaxPODate
    inner join ZI_MININUM_PO_PRICE1 as MinData
      on Item.Material = MinData.Material
    // and Item.NetPriceAmount = MinData.MinPrice
{
    key max(Header.PurchaseOrder) as PO,
    key Item.Material,
    Item.DocumentCurrency,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
    min(Item.NetPriceAmount) as NetAmount,
    Item.PurchaseOrderItemCategory,
    Item.IsReturnsItem ,
    Item.PurchasingDocumentDeletionCode,
   Header.PurchaseOrderDate
}
where Header.PurchaseOrderDate <= $session.system_date
group by
Item.Material , Item.DocumentCurrency,
Item.PurchaseOrderItemCategory,
Item.PurchasingDocumentDeletionCode,
 Item.IsReturnsItem,
 Header.PurchaseOrderDate
