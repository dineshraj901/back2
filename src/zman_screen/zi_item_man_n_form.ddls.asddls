@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'INTERFACE VIEW FOR FORMS'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ITEM_MAN_N_FORM
  as select from ZI_HEADER_MAN_N_FORM as ITEM
  association to parent ZI_HEADER_MAN_N_FORM as _HEADER on  $projection.Man   = _HEADER.Man
                                                and $projection.Banfn = _HEADER.Banfn
{

  key Man,
  key Banfn,
      cast('' as abap.char( 50 )) as MATNR,
      cast('' as abap.char( 70 )) as matdesc,
      cast('' as abap.char( 70 )) as quality,
      
      cast('' as abap.char( 20 )) as s1_initial_rate,
      cast('' as abap.char( 20 )) as s1_final_rate,
      cast('' as abap.char( 20 )) as s1_amount,
      cast('' as abap.char( 20 )) as s2_initial_rate,
      cast('' as abap.char( 20 )) as s2_final_rate,
      cast('' as abap.char( 20 )) as s2_amount,
      cast('' as abap.char( 20 )) as s3_initial_rate,
      cast('' as abap.char( 20 )) as s3_final_rate,
      cast('' as abap.char( 20 )) as s3_amount,
      cast('' as abap.char( 20 )) as last_po,
      cast('' as abap.char( 20 )) as last_po_date,
      cast('' as abap.char( 20 )) as last_po_price,
     _HEADER
}
