@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'supplier quotation'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_supplierquo as select from I_SupplierQuotation_Api01 as _header 
 inner join I_SupplierQuotationItem_Api01 as _item
      on _item.SupplierQuotation = _header.SupplierQuotation 
{
    _header.SupplierQuotation,
    _header.Supplier,
    _header.RequestForQuotation,
    _item.Material,
    _item.SupplierQuotationItem,
    _item.DocumentCurrency,
     @Semantics.amount.currencyCode: 'DocumentCurrency'
    _item.NetAmount
    
}
