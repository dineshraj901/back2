@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order Item Interface'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PUR_ITEM
  as select from    I_PurchaseOrderItemAPI01       as _a
    left outer join I_ProductDescription_2         as _b on  _a.Material = _b.Product
                                                         and _b.Language = 'E'
    left outer join I_PurOrdAccountAssignmentAPI01 as _c on  _a.PurchaseOrder     = _c.PurchaseOrder
                                                         and _c.PurchaseOrderItem = _a.PurchaseOrderItem
    left outer join I_EntProjWrkBrkdwnStrucElmntVH as _d on _d.WBSElementInternalID = _c.WBSElementInternalID
    left outer join I_TaxCodeText                  as _e on _e.TaxCode = _a.TaxCode

  //composition of target_data_source_name as _association_name
{
  key _a.PurchaseOrder,
  key _a.PurchaseOrderItem,
      _a.PurchaseRequisition,
      _a.PurchaseRequisitionItem,
      _a.Material,
      _b.ProductDescription,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      _a.OrderQuantity,
      _a.PurchaseOrderQuantityUnit,
      _a.DocumentCurrency,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      _a.NetAmount,
      _a.OrderPriceUnit,
      _a.NetPriceQuantity,
      _d.ProjectElement,
      _d.Project,
      _d.ProjectDescription,
      _a.TaxCode,
      _e.TaxCodeName,
      case _e.TaxCode
        when 'A0' then '00'
        when 'AA' then '05'
        when 'AB' then '12'
        when 'AC' then '18'
        when 'AD' then '28'
        when 'AE' then '05'
        when 'AF' then '12'
        when 'AG' then '18'
        when 'AH' then '28'
        when 'AI' then '05'
        when 'AJ' then '12'
        when 'AK' then '18'
        when 'AJ' then '28'
        when 'AM' then '05'
        when 'AN' then '12'
        when 'AO' then '18'
        when 'AP' then '28'
        else
        '00'
        end as TaxPer,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      case
           when _e.TaxCode = 'AA'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.05 as abap.dec( 13, 2 ) )
           when _e.TaxCode = 'AB'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.12 as abap.dec( 13, 2 ) )
           when _e.TaxCode = 'AC'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.18 as abap.dec( 13, 2 ) )
      when _e.TaxCode = 'AD'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.28 as abap.dec( 13, 2 ) )
                      when _e.TaxCode = 'AE'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.05 as abap.dec( 13, 2 ) )
           when _e.TaxCode = 'AF'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.12 as abap.dec( 13, 2 ) )
           when _e.TaxCode = 'AG'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.18 as abap.dec( 13, 2 ) )
               when _e.TaxCode = 'AH'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.18 as abap.dec( 13, 2 ) )
       when _e.TaxCode = 'AI'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.05 as abap.dec( 13, 2 ) )
           when _e.TaxCode = 'AJ'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.12 as abap.dec( 13, 2 ) )
           when _e.TaxCode = 'AK'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.18 as abap.dec( 13, 2 ) )
               when _e.TaxCode = 'AL'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.18 as abap.dec( 13, 2 ) )

               when _e.TaxCode = 'AM'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.05 as abap.dec( 13, 2 ) )
           when _e.TaxCode = 'AN'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.12 as abap.dec( 13, 2 ) )
           when _e.TaxCode = 'AO'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.18 as abap.dec( 13, 2 ) )
               when _e.TaxCode = 'AP'
              then  cast (cast(_a.NetAmount as abap.fltp) * 0.18 as abap.dec( 13, 2 ) )
      end   as TaxAmount

      // _association_name // Make association public
}
