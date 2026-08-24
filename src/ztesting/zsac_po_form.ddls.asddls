@EndUserText.label: 'FORMS'
@ObjectModel.query.implementedBy: 'ABAP:ZPO_CL_PDF'
define custom entity ZSAC_PO_FORM
 with parameters P_PURCHASEORDER : ebeln
{
  key PDF : abap.string( 0 );
  
}
