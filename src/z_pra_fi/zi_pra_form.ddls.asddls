@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface for PRA Form'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PRA_FORM
  as select from zpratable

{
  key pra_ref_no                    as PraRefNo,
      invoiceno                     as Invoiceno,
      pradocno                      as Pradocno,
      projectname                   as Projectname,
      ltrim( projectno, '0' )       as Projectno,
      nameofparty                   as Nameofparty,
      itemservice                   as Itemservice,
      purchaseorderitem             as Purchaseorderitem,
      ponumber                      as Ponumber,
      //      podate                      as Podate,

      cast(
        concat(
            concat(
                substring( podate, 7, 2 ),
                '.'
            ),
            concat(
                concat(
                    substring( podate, 5, 2 ),
                    '.'
                ),
                substring( podate, 1, 4 )
            )
        ) as abap.char(10)
      )                             as Podate,

      grnno                         as Grnno,
      //      grndate                     as Grndate,

      cast(
        concat(
            concat(
                substring( grndate, 7, 2 ),
                '.'
            ),
            concat(
                concat(
                    substring( grndate, 5, 2 ),
                    '.'
                ),
                substring( grndate, 1, 4 )
            )
        ) as abap.char(10)
      )                             as Grndate,

      //      actualdate                  as Actualdate,
      cast(
        concat(
            concat(
                substring( actualdate, 7, 2 ),
                '.'
            ),
            concat(
                concat(
                    substring( actualdate, 5, 2 ),
                    '.'
                ),
                substring( actualdate, 1, 4 )
            )
        ) as abap.char(10)
      )                             as Actualdate,

      invoicebasic                  as Invoicebasic,
      basicvalue                    as Basicvalue,
      cgst                          as Cgst,
      sgst                          as Sgst,
      igst                          as Igst,
      gst                           as Gst,
      freightamount                 as Freightamount,
      basiccd                       as Basiccd,
      tax                           as Tax,
      tds                           as Tds,
      typeofpayment                 as Typeofpayment,
      paymenttermsname              as Paymenttermsname,
      currency                      as Currency,
      exchangerate                  as Exchangerate,
      accountingdocument            as Accountingdocument,
      accountingdocitem             as Accountingdocitem,
      accountingdoctype             as Accountingdoctype,
      documenttype                  as Documenttype,
      ltrim(suppliernumber, '0')    as Suppliernumber,
      bgvalue                       as Bgvalue,
      bgno                          as Bgno,
      bgissuedby                    as Bgissuedby,
      //      bgdate                      as Bgdate,
      cast(
        concat(
            concat(
                substring( bgdate, 7, 2 ),
                '.'
            ),
            concat(
                concat(
                    substring( bgdate, 5, 2 ),
                    '.'
                ),
                substring( bgdate, 1, 4 )
            )
        ) as abap.char(10)
      )                             as Bgdate,

      //      bgvalidtill                 as Bgvalidtill,
      cast(
        concat(
            concat(
                substring( bgvalidtill, 7, 2 ),
                '.'
            ),
            concat(
                concat(
                    substring( bgvalidtill, 5, 2 ),
                    '.'
                ),
                substring( bgvalidtill, 1, 4 )
            )
        ) as abap.char(10)
      )                             as Bgvalidtill,

      //      claimperiodupto             as Claimperiodupto,
      cast(
        concat(
            concat(
                substring( claimperiodupto, 7, 2 ),
                '.'
            ),
            concat(
                concat(
                    substring( claimperiodupto, 5, 2 ),
                    '.'
                ),
                substring( claimperiodupto, 1, 4 )
            )
        ) as abap.char(10)
      )                             as Claimperiodupto,

      accountingdocument1           as Accountingdocument1,
      purchasegroup                 as Purchasegroup,
      bcd                           as Bcd,
      cess                          as Cess,
      addduty                       as Addduty,
      others                        as Others,
      remarks                       as Remarks,
      othersded                     as Othersded,
      lrno                          as Lrno,
      //       dlvasperpo                  as Dlvasperpo,
      cast(
        concat(
            concat(
                substring( dlvasperpo, 7, 2 ),
                '.'
            ),
            concat(
                concat(
                    substring( dlvasperpo, 5, 2 ),
                    '.'
                ),
                substring( dlvasperpo, 1, 4 )
            )
        ) as abap.char(10)
      )                             as Dlvasperpo,

      //      lrdate                      as Lrdate,
      cast(
        concat(
            concat(
                substring( lrdate, 7, 2 ),
                '.'
            ),
            concat(
                concat(
                    substring( lrdate, 5, 2 ),
                    '.'
                ),
                substring( lrdate, 1, 4 )
            )
        ) as abap.char(10)
      )                             as Lrdate,

      advance                       as Advance,
      //      paymentdt                   as Paymentdt,
      cast(
        concat(
            concat(
                substring( paymentdt, 7, 2 ),
                '.'
            ),
            concat(
                concat(
                    substring( paymentdt, 5, 2 ),
                    '.'
                ),
                substring( paymentdt, 1, 4 )
            )
        ) as abap.char(10)
      )                             as Paymentdt,

      amtpaid                       as Amtpaid,
      man                           as Man,
      //      creationdate                as Creationdt,
      cast(
        concat(
            concat(
                substring( creationdate, 7, 2 ),
                '.'
            ),
            concat(
                concat(
                    substring( creationdate, 5, 2 ),
                    '.'
                ),
                substring( creationdate, 1, 4 )
            )
        ) as abap.char(10)
      )                             as Creationdt,

      createdby                     as Creationby,
      taxrb                         as Taxrb,
      freightrb                     as Freightrb,
      billrb                        as Billrb,
      netamtpay                     as Netamtpay,
      mop                           as Mop,
      subtot                        as Subtot,
      subtotded                     as Subtotded,
      retention1                    as Retention,
      paytermdesc                   as PayDesc,
      packagingamount               as PackFrwd,
      supplierinvoiceidbyinvcgparty as InvoiceRef,
      //      supplierinvdocdt              as InvoiceDt,

      cast(
        concat(
            concat(
                substring( supplierinvdocdt, 7, 2 ),
                '.'
            ),
            concat(
                concat(
                    substring( supplierinvdocdt, 5, 2 ),
                    '.'
                ),
                substring( supplierinvdocdt, 1, 4 )
            )
        ) as abap.char(10)
      )                             as InvoiceDt,

      cast('' as abap.char( 100 ))  as SuppNameCode,
      cast('' as abap.char( 60 ))   as PayTerms,
      cast('' as abap.char( 30 ))   as VenInv_Dt,
      cast('' as abap.char( 30 ))   as PredBy_Dt,
      cast('' as abap.char( 15 ))   as CurrExhg,
      cast('' as abap.char( 30 ))   as AppName1,
      cast('' as abap.char( 10 ))   as AppName1Date,
      cast('' as abap.char( 30 ))   as AppName2,
      cast('' as abap.char( 10 ))   as AppName2Date,
      cast('' as abap.char( 30 ))   as AppName3,
      cast('' as abap.char( 10 ))   as AppName3Date,
      cast('' as abap.char( 30 ))   as AppName4,
      cast('' as abap.char( 10 ))   as AppName4Date,
      cast('' as abap.char( 30 ))   as AppName5,
      cast('' as abap.char( 10 ))   as AppName5Date,
      cast('' as abap.char( 30 ))   as AppName6,
      cast('' as abap.char( 10 ))   as AppName6Date
}
