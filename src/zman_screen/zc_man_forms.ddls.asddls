@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PROJECTION : MAN FORMS'

@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
@Metadata.allowExtensions: true
define root view entity ZC_MAN_FORMS
  provider contract transactional_query
  as projection on ZI_MAN_FORMS

{
  key     Man,
  key     Banfn,
          Purgrp,
          Remarks,
          Reason,
          PropDate,
          PreBy,
          ItemText,
          RepeatOrder,
          Reference,
          Purchaseordertype,
          Purchasingorganization,
          Cancel,
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_MAN_FORM'
  virtual FileName   : abap.char( 50 ),
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_MAN_FORM'
          @Semantics.mimeType: true
  virtual MimeType   : abap.char( 50 ),
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_MAN_FORM'
          @Semantics.largeObject:{
            mimeType: 'MimeType',
            fileName: 'FileName',
            contentDispositionPreference: #ATTACHMENT
          }
  virtual Attachment : abap.rawstring( 0 ),
          /* Associations */
          _Item     : redirected to composition child ZC_MAN_FORMS_ITEM,

          _Supplier : redirected to composition child ZC_MAN_SUPPLIER_SUPPLIER

}
