@EndUserText.label: 'ABSTACT ENTITY FOR UPLOAD'
define root abstract entity ZABS_EXCEL_UPLOAD

{
// Dummy is a dummy field
@UI.hidden: true
dummy : abap_boolean;
     _StreamProperties : association [1] to ZABS_ULOAD_N on 1 = 1;
    
    
}
