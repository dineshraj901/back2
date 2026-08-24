@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'INTERFACE VIEW - MAN APPROVAL'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_APPROVAL2 as select from zman_approval_h as _header 
inner join zman_approval_i as _item on _header.man = _item.man
and _header.reject_ind <> 'X' 




{

    key _header.man,
    _header.purchasinggroup,
   _item.level_no,
   _item.status,
   _item.approval_no

}

where _item.status<> 'X'
