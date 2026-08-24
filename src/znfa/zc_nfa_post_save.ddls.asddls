@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'NFA POST SAVE'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_NFA_POST_SAVE
//  provider contract transactional_query
  as projection on ZI_NFA_POST_SAVE
{
  key     Nfa,
  key     Purchasedoc,
          Notedate,
          Item,
          Projectno,
          Projectname,
          Purchasereq,
          Wbselement,
          Vendorreqref,
          Currency,
          @Semantics.amount.currencyCode : 'currency'
          Approvalamt,
          Podate,
          @Semantics.amount.currencyCode : 'currency'
          Povalue,
          BudgetWbs,
          Poorg,
          Pogroup,
          Vendor,
          Vendorname,
          Paytermsasper,
          Paytermsactual,
          @Semantics.amount.currencyCode : 'currency'
          Edcgstasper,
          @Semantics.amount.currencyCode : 'currency'
          Edcgstactua,
          @Semantics.amount.currencyCode : 'currency'
          Taxasper,
          @Semantics.amount.currencyCode : 'currency'
          Taxactua,
          @Semantics.amount.currencyCode : 'currency'
          Igstasper,
          @Semantics.amount.currencyCode : 'currency'
          Igstactua,
          Pandfasper,
          Pandfactua,
          Longtext,
          CreatedBy,
          CreatedName,
          CreatedDate,
          CreatedTime,
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_NFA_FORM'
  virtual FileName   : abap.char( 60 ),
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_NFA_FORM'
          @Semantics.mimeType: true
  virtual MimeType   : abap.char( 60 ),
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_NFA_FORM'
          @Semantics.largeObject:{
            mimeType: 'MimeType',
            fileName: 'FileName',
            contentDispositionPreference: #ATTACHMENT
          }
  virtual Attachment : abap.rawstring( 0 ),

          _Item : redirected to composition child ZC_NFA_POST_ITEM_SAVE
}
