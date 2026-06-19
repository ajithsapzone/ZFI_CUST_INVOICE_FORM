@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Project View for Cust Inv Header/Item'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]

define root view entity ZD11_C_CUST_INOVICE
  provider contract transactional_query
  as projection on ZD11_I_CUST_INVOICE
{
  key     CompanyCode,
  key     AccountingDocument,
  key     FiscalYear,
 // key     AccountingDocumentItem,

          AccountingDocumentType,
          DocumentDate,
          PostingDate,
          TransactionCurrency,
          Reference1InDocumentHeader,
          AccountingDocumentHeaderText,
          AccountingDocCreatedByUser,
          NetAmountIsPosted,
          TaxBaseAmountIsNetAmount,
//          GLAccount,
//
//          @Semantics.amount.currencyCode: 'TransactionCurrency'
//          AmountInTransactionCurrency,
//
//          Customer,
//          TaxCode,
//          CostCenter,
//          ProfitCenter,


          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZD11_CL_CUST_INVOICE'
  virtual FileName   : abap.char(255),

          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZD11_CL_CUST_INVOICE'
          @Semantics.mimeType: true
  virtual MimeType   : abap.char(128),

          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZD11_CL_CUST_INVOICE'
          @Semantics.largeObject: {
            mimeType: 'MimeType',
            fileName: 'FileName',
            contentDispositionPreference: #INLINE
          }
  virtual Attachment : abap.rawstring(0)
}
