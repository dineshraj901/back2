@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'NFA POST SAVE ITEM'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_NFA_POST_ITEM_SAVE
  as select from znfa_item
  association to parent ZI_NFA_POST_SAVE as _Header on  _Header.Nfa         = $projection.Nfa
                                                    and _Header.Purchasedoc = $projection.Purchasedoc
{
  key nfa              as Nfa,
  key purchasedoc      as Purchasedoc,
  key purchasedocitem  as Purchasedocitem,
  key materialcode     as Materialcode,
      materialdesc     as Materialdesc,
      actualqty        as Actualqty,
      uom              as Uom,
      amended_qty      as AmendedQty,
      auom             as Auom,
      unitprice        as Unitprice,
      actualpoprice    as Actualpoprice,
      amendedunitprice as Amendedunitprice,
      actualtaxcode    as Actualtaxcode,
      taxdesc          as Taxdesc,
      taxamount        as Taxamount,
      amendedtaxcode   as Amendedtaxcode,
      
       _Header
}
