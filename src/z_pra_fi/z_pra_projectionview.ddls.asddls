@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Z_PRA_Projection view'
@Metadata.ignorePropagatedAnnotations: true


@UI.headerInfo: {
  typeName: 'PRA',
  typeNamePlural: 'PRA'
}


define root view entity Z_PRA_Projectionview
  provider contract transactional_query
  //as select from
  as projection on Z_PRA_DataDef
  //composition of target_data_source_name as _association_name
{

      @UI.facet: [{
        id:       'GeneralInfo',
        type:     #IDENTIFICATION_REFERENCE,
        label:    'General Information',
        position: 10
      }]

      @UI.lineItem:       [{ position: 10, label: 'PRA Ref No' }]
      @UI.identification: [{ position: 10, label: 'PRA Ref No' }]
      @EndUserText.label: 'PRA Ref No'
  key pra_ref_no,

      @UI.lineItem: [{ position: 20, label: 'Invoice No' }]
      @UI.identification: [{ position: 20 }]
      @EndUserText.label: 'Invoice No'
      invoiceno,

      @UI.lineItem: [{ position: 30, label: 'PRA Doc No' }]
      @UI.identification: [{ position: 30 }]
      @EndUserText.label: 'PRA Doc No'
      pradocno,

      @UI.lineItem: [{ position: 40, label: 'Project Name' }]
      @UI.identification: [{ position: 40 }]
      @EndUserText.label: 'Project Name'
      projectname,

      @UI.lineItem: [{ position: 50, label: 'Project No' }]
      @UI.identification: [{ position: 50 }]
      @EndUserText.label: 'Project No'
      projectno,

      @UI.lineItem: [{ position: 60, label: 'Name of Party' }]
      @UI.identification: [{ position: 60 }]
      @EndUserText.label: 'Name of Party'
      nameofparty,

      @UI.lineItem: [{ position: 70, label: 'Item Service' }]
      @UI.identification: [{ position: 70 }]
      @EndUserText.label: 'Item Service'
      itemservice,

      @UI.lineItem: [{ position: 80, label: 'PO Item' }]
      @UI.identification: [{ position: 80 }]
      @EndUserText.label: 'PO Item'
      purchaseorderitem,

      @UI.lineItem: [{ position: 90, label: 'PO Number' }]
      @UI.identification: [{ position: 90 }]
      @EndUserText.label: 'PO Number'
      ponumber,

      @UI.lineItem: [{ position: 100, label: 'PO Date' }]
      @UI.identification: [{ position: 100 }]
      @EndUserText.label: 'PO Date'
      podate,

      @UI.lineItem: [{ position: 110, label: 'GRN No' }]
      @UI.identification: [{ position: 110 }]
      @EndUserText.label: 'GRN No'
      grnno,

      @UI.lineItem: [{ position: 120, label: 'GRN Date' }]
      @UI.identification: [{ position: 120 }]
      @EndUserText.label: 'GRN Date'
      grndate,

      @UI.lineItem: [{ position: 130, label: 'Actual Date' }]
      @UI.identification: [{ position: 130 }]
      @EndUserText.label: 'Actual Date'
      actualdate,

      @UI.lineItem: [{ position: 140, label: 'Invoice Basic' }]
      @UI.identification: [{ position: 140 }]
      @EndUserText.label: 'Invoice Basic'
      invoicebasic,

      @UI.lineItem: [{ position: 150, label: 'Basic Value' }]
      @UI.identification: [{ position: 150 }]
      @EndUserText.label: 'Basic Value'
      basicvalue,

      @UI.lineItem: [{ position: 160, label: 'CGST' }]
      @UI.identification: [{ position: 160 }]
      @EndUserText.label: 'CGST'
      cgst,

      @UI.lineItem: [{ position: 170, label: 'SGST' }]
      @UI.identification: [{ position: 170 }]
      @EndUserText.label: 'SGST'
      sgst,

      @UI.lineItem: [{ position: 180, label: 'IGST' }]
      @UI.identification: [{ position: 180 }]
      @EndUserText.label: 'IGST'
      igst,

      @UI.lineItem: [{ position: 190, label: 'GST' }]
      @UI.identification: [{ position: 190 }]
      @EndUserText.label: 'GST'
      gst,

      @UI.lineItem: [{ position: 200, label: 'Freight Amount' }]
      @UI.identification: [{ position: 200 }]
      @EndUserText.label: 'Freight Amount'
      freightamount,

      @UI.lineItem: [{ position: 210, label: 'Basic CD' }]
      @UI.identification: [{ position: 210 }]
      @EndUserText.label: 'Basic CD'
      basiccd,

      @UI.lineItem: [{ position: 220, label: 'Tax' }]
      @UI.identification: [{ position: 220 }]
      @EndUserText.label: 'Tax'
      tax,

      @UI.lineItem: [{ position: 230, label: 'TDS' }]
      @UI.identification: [{ position: 230 }]
      @EndUserText.label: 'TDS'
      tds,

      @UI.lineItem: [{ position: 240, label: 'Type of Payment' }]
      @UI.identification: [{ position: 240 }]
      @EndUserText.label: 'Type of Payment'
      typeofpayment,

      @UI.lineItem: [{ position: 250, label: 'Payment Terms' }]
      @UI.identification: [{ position: 250 }]
      @EndUserText.label: 'Payment Terms'
      paymenttermsname,

      @UI.lineItem: [{ position: 260, label: 'Currency' }]
      @UI.identification: [{ position: 260 }]
      @EndUserText.label: 'Currency'
      currency,

      @UI.lineItem: [{ position: 270, label: 'Exchange Rate' }]
      @UI.identification: [{ position: 270 }]
      @EndUserText.label: 'Exchange Rate'
      exchangerate,

      @UI.lineItem: [{ position: 280, label: 'Accounting Document' }]
      @UI.identification: [{ position: 280 }]
      @EndUserText.label: 'Accounting Document'
      accountingdocument,

      @UI.lineItem: [{ position: 290, label: 'Accounting Doc Item' }]
      @UI.identification: [{ position: 290 }]
      @EndUserText.label: 'Accounting Doc Item'
      accountingdocitem,

      @UI.lineItem: [{ position: 300, label: 'Accounting Doc Type' }]
      @UI.identification: [{ position: 300 }]
      @EndUserText.label: 'Accounting Doc Type'
      accountingdoctype,

      @UI.lineItem: [{ position: 310, label: 'Document Type' }]
      @UI.identification: [{ position: 310 }]
      @EndUserText.label: 'Document Type'
      documenttype,

      //      @UI.lineItem: [{ position: 320, label: 'Supplier Number' }]
      //      @UI.identification: [{ position: 320 }]
      //      @EndUserText.label: 'Supplier Number'
      suppliernumber,

      @UI.lineItem: [{ position: 330, label: 'BG Value' }]
      @UI.identification: [{ position: 330 }]
      @EndUserText.label: 'BG Value'
      bgvalue,

      @UI.lineItem: [{ position: 340, label: 'BG No' }]
      @UI.identification: [{ position: 340 }]
      @EndUserText.label: 'BG No'
      bgno,

      @UI.lineItem: [{ position: 350, label: 'BG Issued By' }]
      @UI.identification: [{ position: 350 }]
      @EndUserText.label: 'BG Issued By'
      bgissuedby,

      @UI.lineItem: [{ position: 360, label: 'BG Date' }]
      @UI.identification: [{ position: 360 }]
      @EndUserText.label: 'BG Date'
      bgdate,

      @UI.lineItem: [{ position: 370, label: 'BG Valid Till' }]
      @UI.identification: [{ position: 370 }]
      @EndUserText.label: 'BG Valid Till'
      bgvalidtill,

      @UI.lineItem: [{ position: 380, label: 'Claim Period Upto' }]
      @UI.identification: [{ position: 380 }]
      @EndUserText.label: 'Claim Period Upto'
      claimperiodupto,

      @UI.lineItem: [{ position: 280, label: 'Accounting DocumentNew' }]
      @UI.identification: [{ position: 280 }]
      @EndUserText.label: 'Accounting DocumentNew'
      accountingdocument1,
      purchasegroup,
      bcd,
      cess,
      addduty,
      others,
      remarks,
      othersded,
      lrno,
      dlvasperpo,
      lrdate,
      advance,
      paymentdt,
      amtpaid,
      man,
      creationdate,
      createdby,
      taxrb,
      freightrb,
      billrb,
      netamtpay,
      mop,
      subtot,
      subtotded,
      pracancel,
      dedremarks,
      retention,
      prepby,
      prepon,
      paytermdesc,
      packagingamount,
      supplierinvdocdt,
      supplierinvoiceidbyinvcgparty,
      mandate
      //    _association_name // Make association public
}
