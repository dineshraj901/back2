@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'NFA POST SAVE ITEM'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_NFA_POST_ITEM_SAVE
  //provider contract transactional_query
  as projection on ZI_NFA_POST_ITEM_SAVE
{
  key Nfa,
  key Purchasedoc,
  key Purchasedocitem,
  key Materialcode,
      Materialdesc,
      Actualqty,
      Uom,
      AmendedQty,
      Auom,
      Unitprice,
      Actualpoprice,
      Amendedunitprice,
      Actualtaxcode,
      Taxdesc,
      Taxamount,
      Amendedtaxcode,
      /* Associations */

      _Header : redirected to parent ZC_NFA_POST_SAVE
}
