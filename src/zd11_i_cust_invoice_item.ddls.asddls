@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Invoice Item'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZD11_I_CUST_INVOICE_ITEM as select from I_JournalEntryItem
association to parent ZD11_I_CUST_INVOICE_HEADER as _Header on $projection.CompanyCode = _Header.CompanyCode 
                                                           and $projection.AccountingDocument = _Header.AccountingDocument
                                                           and $projection.FiscalYear = _Header.FiscalYear
                                                           
{
  key CompanyCode,
  key AccountingDocument,
  key FiscalYear,
  key AccountingDocumentItem,
  key Ledger,
  key LedgerGLLineItem,
  key SourceLedger,
      GLAccount,
      TransactionCurrency,
      @Aggregation.default: #SUM
      @Semantics: { amount : { currencyCode: 'TransactionCurrency' } }
      AmountInTransactionCurrency,
      Customer,
      TaxCode,
      CostCenter,
      ProfitCenter,
      _Header
}
