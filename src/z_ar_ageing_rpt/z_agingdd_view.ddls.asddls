@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view_ar details'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@Analytics.dataCategory: #CUBE

@ObjectModel.usageType: {
    serviceQuality: #D,
    sizeCategory:   #XXL,
    dataClass:      #TRANSACTIONAL
}


@UI.presentationVariant: [{
    sortOrder: [ { by: 'Customer', direction: #ASC } ],
    visualizations: [{ type: #AS_LINEITEM }]
   , maxItems: 50000 -- Sets default rows loaded to 100 instead of 20
}]

define root view entity Z_AgingDD_view
  provider contract transactional_query
  as projection on Z_AgingDD

  //define view entity Z_AgingDD_view
  //as projection on Z_AgingDD
{
        @UI.lineItem: [{ position: 90 }] //,importance: #HIGH }]
        @EndUserText.label: ' Journal Entry'
        key   AccountingDocument,


        @UI.selectionField: [{ position: 20 }]
        @UI.lineItem: [{ position: 10 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' Customer Code'
          @Consumption.valueHelpDefinition: [{
      entity: {
          name: 'ZI_CUSTOMER',
          element: 'Customer'
      }
  }]
        Customer,
        @UI.lineItem: [{ position: 20 }] //,importance: #HIGH }]  ,importance: #HIGH }]
        @EndUserText.label: ' Customer Name'
        CustomerName,
        @UI.selectionField: [{ position: 40 }]
        @UI.lineItem: [{ position: 30 }]
        @EndUserText.label: ' Reconciliation Account '
        GLAccount,
        @UI.lineItem: [{ position: 40}] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' Reconciliation Account Name'
        GLAccountName,
        @UI.lineItem: [{ position: 50 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: 'Project External ID'
                @Consumption.valueHelpDefinition: [{
      entity: {
          name: 'ZI_PROJECT',
          element: 'ProjectElement'
      }
  }]
        ProjectElement,  
         @UI.lineItem: [{ position: 60 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' WBS Element Internal ID'
        WBSElementInternalID,
        @UI.selectionField: [{ position: 30 }]  
        @UI.lineItem: [{ position: 70 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' Profit Center'
                @Consumption.valueHelpDefinition: [{
      entity: {
          name: 'ZI_PROFITCENTER',
          element: 'ProfitCenter'
      }
  }]
        
        ProfitCenter,
        @UI.selectionField: [{ position: 10 }]
        @UI.lineItem: [{ position: 80 }] //,importance: #HIGH }] ,importance: #HIGH }]
        @EndUserText.label: ' Company Code'
        @Consumption.filter.mandatory: true // 18.06.2026
        CompanyCode,            
        @UI.lineItem: [{ position: 100 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' Document Date'
        DocumentDate,        
        @UI.lineItem: [{ position: 110 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' Posting Date'
        PostingDate,
        @UI.selectionField: [{ position: 50 }]
       @Consumption.filter.mandatory: true // 18.06.2026
        @UI.lineItem: [{ position: 120 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' NetDue Date'
        NetDueDate,

        //@UI.hidden: true
        CompanyCodeCurrency,
        @UI.selectionField: [{ position: 60 }]
        TransactionCurrency,
        
        
        @UI.lineItem: [{ position: 130 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: 'Invoice Reference'
        InvoiceReference,
        @UI.lineItem: [{ position: 140 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' Document Type'        
        AccountingDocumentType,
        @UI.lineItem: [{ position: 150 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' PaymentTerms'        
        PaymentTerms,
        @UI.selectionField: [{ position: 70 }]
        @UI.lineItem: [{ position: 160 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' Spl GL indicator'        
        SpecialGLCode,
        @UI.lineItem: [{ position: 170 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: 'Baseline Date'
         BaselineDate,
        @UI.lineItem: [{ position: 180 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: 'Sales Order'        
        SalesDocument,
       
        @UI.lineItem: [{ position: 190 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' Net Days'
        NetDays,    
         //      @UI.lineItem: [{ position: 140,importance: #HIGH, exclude: true} ]  //#LOW, exclude: true}
        //   @EndUserText.label: ' Total Amount CC'
        //@Semantics: { amount : {currencyCode: 'CompanyCodeCurrency'} }
        //  AmountInCompanyCodeCurrency,
        @UI.lineItem: [{ position: 200 }] //,importance: #HIGH }] ,importance: #HIGH}]
        @EndUserText.label: ' Total Amount CC'
        AmountInCC,
        
        @UI.lineItem: [{ position: 210 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' Total Amount FC'
        @Semantics: { amount : {currencyCode: 'TransactionCurrency'} }
        AmountInTransactionCurrency,

        @UI.lineItem: [{ position: 220 }] //,importance: #HIGH }] ,importance: #HIGH  }]
        @EndUserText.label: ' Not Due'
        @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
        NotDue
//        @UI.lineItem: [{ position: 230 }] //,importance: #HIGH }] ,importance: #HIGH  }]
//        @EndUserText.label: ' 0-30'
//        @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//        Bucket0To30,
//        @UI.lineItem: [{ position: 240}] //,importance: #HIGH }]  ,importance: #HIGH }]
//        @EndUserText.label: ' 31-45'
//        @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//        Bucket31To45,
//        @UI.lineItem: [{ position: 250 }] //,importance: #HIGH }] ,importance: #HIGH  }]
//        @EndUserText.label: ' 46-60'
//        @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//        Bucket46To60,
//        @UI.lineItem: [{ position: 260 }] //,importance: #HIGH }] ,importance: #HIGH }]
//        @EndUserText.label: ' 61-90'
//        @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//        Bucket61To90,
//        @UI.lineItem: [{ position: 270 }] //,importance: #HIGH }]  ,importance: #HIGH  }]
//        @EndUserText.label: ' 91-120'
//        @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//        Bucket91To120,
//        @UI.lineItem: [{ position: 280 }] //,importance: #HIGH }]  ,importance: #HIGH }]
//        @EndUserText.label: ' 121-180'
//        @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//        Bucket121To180,
//        @UI.lineItem: [{ position: 290 }] //,importance: #HIGH }]  ,importance: #HIGH  }]
//        @EndUserText.label: ' 181-360'
//        @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//        Bucket181To360,
//        @UI.lineItem: [{ position: 300}] //,importance: #HIGH }]  , importance: #HIGH }]
//        @EndUserText.label: ' Above 360'
//        @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//        BucketAbove360

// 15.06.2026
,
@UI.lineItem: [{ position: 230, importance: #HIGH }]
@EndUserText.label: '0-15 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_0_15Days,

@UI.lineItem: [{ position: 240 }] //, importance: #HIGH }]
@EndUserText.label: '15-30 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_15_30Days,

@UI.lineItem: [{ position: 250}] //, importance: #HIGH }]
@EndUserText.label: '30-45 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_30_45Days,

@UI.lineItem: [{ position: 260}] //, importance: #HIGH }]
@EndUserText.label: '45-60 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_45_60Days,

@UI.lineItem: [{ position: 270}] //, importance: #HIGH }]
@EndUserText.label: '60-90 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_60_90Days,

@UI.lineItem: [{ position: 280}] //, importance: #HIGH }]
@EndUserText.label: '90-120 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_90_120Days,

@UI.lineItem: [{ position: 290}] //, importance: #HIGH }]
@EndUserText.label: '120-180 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_120_180Days,

@UI.lineItem: [{ position: 300}] //, importance: #HIGH }]
@EndUserText.label: '180-270 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_180_270Days,

@UI.lineItem: [{ position: 310}] //, importance: #HIGH }]
@EndUserText.label: '270-365 Days'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_270_365Days,

@UI.lineItem: [{ position: 320}] //, importance: #HIGH }]
@EndUserText.label: '1-2 Years'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_1_2Years,

@UI.lineItem: [{ position: 330}] //, importance: #HIGH }]
@EndUserText.label: '2-3 Years'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_2_3Years,

@UI.lineItem: [{ position: 340}] //, importance: #HIGH }]
@EndUserText.label: '3-5 Years'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_3_5Years,

@UI.lineItem: [{ position: 350}] //, importance: #HIGH }]
@EndUserText.label: 'Above 5 Years'
@Semantics.amount.currencyCode: 'CompanyCodeCurrency'
Bucket_Above5Years
}
