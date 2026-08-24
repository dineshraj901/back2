@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PROJECTION  VIEW FOR FORMS ITEM'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_ITEM_MAN_N_FORM as projection on ZI_ITEM_MAN_N_FORM
{
    key Man,
    key Banfn,
    MATNR,
    matdesc,
    quality,
    s1_initial_rate,
    s1_final_rate,
    s1_amount,
    s2_initial_rate,
    s2_final_rate,
    s2_amount,
    s3_initial_rate,
    s3_final_rate,
    s3_amount,
    last_po,
    last_po_date,
    last_po_price,
    /* Associations */
    _HEADER : redirected to parent ZC_HEADER_MAN_N_FORM
}
