@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Project View for Customer Invoice Item'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZD11_C_CUST_INVOICE_ITEM  as projection on ZD11_I_CUST_INVOICE_ITEM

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
      @Semantics: { amount : { currencyCode: 'TransactionCurrency' } }
      AmountInTransactionCurrency,
      Customer,
      TaxCode,
      CostCenter,
      ProfitCenter,
      /* Associations */
      _header: redirected to parent ZD11_C_CUST_INVOICE_HEADER
}
