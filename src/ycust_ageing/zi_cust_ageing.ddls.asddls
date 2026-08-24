@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CUSTOMER AGEING'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.supportedCapabilities: [

  #CDS_MODELING_DATA_SOURCE,

  #CDS_MODELING_ASSOCIATION_TARGET

]

define root view entity ZI_CUST_AGEING
  as select distinct from I_JournalEntryItem as Item
    left outer join       ZI_REF_CUST        as _Ref on  _Ref.AccountingDocument = Item.AccountingDocument
                                                     and _Ref.CompanyCode        = Item.CompanyCode
                                                     and _Ref.FiscalYear         = Item.FiscalYear
{
  key  Item.CompanyCode,
  key  Item.AccountingDocument,
  key  Item.FiscalYear,
  key  Item.Customer,
       Item.WBSElementInternalID,
       Item.Project,
       _Ref.Reference2IDByBusinessPartner

}

where
      Item.WBSElementInternalID is not initial
  and Item.Customer             <> ''
