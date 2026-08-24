@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'zi_supplierquo'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_supplierquo1 as select from I_SupplierQuotation_Api01 as _header 
 inner join I_SupplierQuotationItem_Api01 as _item
      on _item.SupplierQuotation = _header.SupplierQuotation 
 left outer join I_PaymentTermsText as _teams on _header.PaymentTerms = _teams.PaymentTerms
{
    _header.SupplierQuotation,
    _header.Supplier,
    _header.RequestForQuotation,
    _item.Material,
    _item.SupplierQuotationItem,
    _item.DocumentCurrency,
    _header.PaymentTerms,
      _teams.PaymentTermsDescription,
     @Semantics.amount.currencyCode: 'DocumentCurrency'
    _item.NetAmount,
         @Semantics.amount.currencyCode: 'DocumentCurrency'
     _item.NetPriceAmount
} 
