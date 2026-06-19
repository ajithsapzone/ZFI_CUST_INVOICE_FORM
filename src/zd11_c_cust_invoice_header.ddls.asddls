@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Project View for Customer Invoice Header'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZD11_C_CUST_INVOICE_HEADER
  provider contract transactional_query
  as projection on ZD11_I_CUST_INVOICE_HEADER
{
  key     CompanyCode,
  key     AccountingDocument,
  key     FiscalYear,
          AccountingDocumentType,
          DocumentDate,
          PostingDate,
          TransactionCurrency,
          Reference1InDocumentHeader,
          AccountingDocumentHeaderText,
          AccountingDocCreatedByUser,
          NetAmountIsPosted,
          TaxBaseAmountIsNetAmount,
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZD11_CL_CUST_INVOICE'
  virtual FileName   : abap.char(255),

          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZD11_CL_CUST_INVOICE'
          @Semantics.mimeType: true
  virtual MimeType   : abap.char(128),

          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZD11_CL_CUST_INVOICE'
          @Semantics.largeObject: {
            mimeType: 'MimeType',
            fileName: 'FileName',
            contentDispositionPreference: #ATTACHMENT
          }
  virtual Attachment : abap.rawstring(0),

          /* Associations */
          _item : redirected to composition child ZD11_C_CUST_INVOICE_ITEM
}
