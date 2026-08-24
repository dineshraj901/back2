@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'INTERFACE VIEW - MAN APPROVAL'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_APPROVAL1 as select from zman_master as _HEADER
left outer join zman_approval_h as _ITEM on _HEADER.man = _ITEM.man 
and _ITEM.reject_ind <> 'X' 




{

    key _HEADER.man,
    _HEADER.banfn,
      cast('1' as abap.char( 1 )) as LEVEL_NO,
     _HEADER.cancel ,
     _ITEM.reject_ind
}
where _ITEM.man is null and _HEADER.cancel <> 'X' // and _ITEM.reject_ind <> 'X'
