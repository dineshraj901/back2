@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN FORMS'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_MAN_FORMS
  as select from zman_master
  composition [0..*] of ZI_MAN_FORMS_ITEM    as _Item //on _Item.PurchaseRequisition = $projection.PurchaseRequisition
  composition [0..*] of ZI_MAN_FORM_SUPPLIER as _Supplier
{
  key man                    as Man,
  key banfn                  as Banfn,
      purgrp                 as Purgrp,
      remarks                as Remarks,
      reason                 as Reason,
      prop_date              as PropDate,
      pre_by                 as PreBy,
      item_text              as ItemText,
      repeat_order           as RepeatOrder,
      reference              as Reference,
      purchaseordertype      as Purchaseordertype,
      purchasingorganization as Purchasingorganization,
      cancel                 as Cancel,
       
      _Item,
      _Supplier
}
