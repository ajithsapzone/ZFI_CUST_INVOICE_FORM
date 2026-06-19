@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Invoice Header'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZD11_I_CUST_INVOICE_HEADER as select from I_JournalEntry 
  composition[0..*] of ZD11_I_CUST_INVOICE_ITEM as _item 
  
{
  key CompanyCode,
  key AccountingDocument,
  key FiscalYear,
      AccountingDocumentType,
      DocumentDate,
      PostingDate,
      TransactionCurrency,
      Reference1InDocumentHeader,
      AccountingDocumentHeaderText,
      AccountingDocCreatedByUser,
      NetAmountIsPosted,
      TaxBaseAmountIsNetAmount,
      _item
      
}
