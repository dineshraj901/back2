@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'NFA POST SAVE'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_NFA_POST_SAVE
  as select from znfa_header
  composition [0..*] of ZI_NFA_POST_ITEM_SAVE as _Item
  //  composition of target_data_source_name as _association_name
{
  key nfa            as Nfa,
  key purchasedoc    as Purchasedoc,
      notedate       as Notedate,
      item           as Item,
      projectno      as Projectno,
      projectname    as Projectname,
      purchasereq    as Purchasereq,
      wbselement     as Wbselement,
      vendorreqref   as Vendorreqref,
      currency       as Currency,
      @Semantics.amount.currencyCode : 'currency'
      approvalamt    as Approvalamt,
      podate         as Podate,
      @Semantics.amount.currencyCode : 'currency'
      povalue        as Povalue,
      budget_wbs     as BudgetWbs,
      poorg          as Poorg,
      pogroup        as Pogroup,
      vendor         as Vendor,
      vendorname     as Vendorname,
      paytermsasper  as Paytermsasper,
      paytermsactual as Paytermsactual,
      @Semantics.amount.currencyCode : 'currency'
      edcgstasper    as Edcgstasper,
      @Semantics.amount.currencyCode : 'currency'
      edcgstactua    as Edcgstactua,
      @Semantics.amount.currencyCode : 'currency'
      taxasper       as Taxasper,
      @Semantics.amount.currencyCode : 'currency'
      taxactua       as Taxactua,
      @Semantics.amount.currencyCode : 'currency'
      igstasper      as Igstasper,
      @Semantics.amount.currencyCode : 'currency'
      igstactua      as Igstactua,
      pandfasper     as Pandfasper,
      pandfactua     as Pandfactua,
      longtext       as Longtext,
      createdby      as CreatedBy,
      createdname    as CreatedName,
      createdt       as CreatedDate,
      createdtime    as CreatedTime,

      _Item
      //_association_name // Make association public
}
