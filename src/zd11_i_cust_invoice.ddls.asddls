@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Invoice Header and Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZD11_I_CUST_INVOICE
  as select from I_JournalEntry as Header
  //    inner join I_JournalEntryItem as item on  Header.CompanyCode        = item.CompanyCode                                               and Header.FiscalYear         = item.FiscalYear                                               and Header.AccountingDocument = item.AccountingDocument


{
  key Header.CompanyCode,
  key Header.AccountingDocument,
  key Header.FiscalYear,
      //  key item.AccountingDocumentItem,
      Header.AccountingDocumentType,
      Header.DocumentDate,
      Header.PostingDate,
      Header.TransactionCurrency,
      Header.Reference1InDocumentHeader,
      Header.AccountingDocumentHeaderText,
      Header.AccountingDocCreatedByUser,
      Header.NetAmountIsPosted,
      Header.TaxBaseAmountIsNetAmount
      //    item.GLAccount,
      //   @Aggregation.default: #SUM
      //      @Semantics: { amount : {currencyCode: 'TransactionCurrency'} }
      //      item.AmountInTransactionCurrency,
      //      item.Customer,
      //      item.TaxCode,
      //      item.CostCenter,
      //      item.ProfitCenter
}
/* Filter only Customer Invoice document types */
//where
//     Header.AccountingDocumentType = 'DR'
//  or Header.AccountingDocumentType = 'DG'
//  or Header.AccountingDocumentType = 'DZ'
