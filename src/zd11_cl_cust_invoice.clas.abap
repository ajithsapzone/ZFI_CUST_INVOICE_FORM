CLASS zd11_cl_cust_invoice DEFINITION
  PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_sadl_exit_calc_element_read.

    CLASS-METHODS: get_pdf
      IMPORTING
        im_v_company_code TYPE zd11_c_cust_inovice-companycode        "← ADD
        im_v_acc_inv      TYPE zd11_c_cust_inovice-accountingdocument
        im_v_fiscal_year  TYPE zd11_c_cust_inovice-fiscalyear
      RETURNING
        VALUE(rv_v_pdf)   TYPE xstring
      RAISING
        cx_fp_fdp_error
        cx_fp_form_reader
        cx_fp_ads_util.

    CLASS-DATA: mc_duplicate_call TYPE abap_boolean.

ENDCLASS.


CLASS zd11_cl_cust_invoice IMPLEMENTATION.

  METHOD get_pdf.

    mc_duplicate_call = abap_true.

    TRY.
        DATA(lo_fdp_api) = cl_fp_fdp_services=>get_instance(
            iv_max_depth          = 1
            iv_service_definition = 'ZD11_SD_CUST_INVOICE' ).

        DATA(lt_keys) = lo_fdp_api->get_keys( ).

        TRY.
            lt_keys[ name = 'COMPANYCODE' ]-value        = im_v_company_code. "← ADD
            lt_keys[ name = 'ACCOUNTINGDOCUMENT' ]-value = im_v_acc_inv.
            lt_keys[ name = 'FISCALYEAR' ]-value         = im_v_fiscal_year.
          CATCH cx_sy_itab_line_not_found.
            RAISE EXCEPTION TYPE cx_fp_fdp_error.
        ENDTRY.

        DATA(lv_data)   = lo_fdp_api->read_to_xml_v2( it_select = lt_keys ).
        DATA(lo_reader) = cl_fp_form_reader=>create_form_reader( 'ZD11_CUST_INVOICE' ).
        DATA(ls_layout) = lo_reader->get_layout( ).

        cl_fp_ads_util=>render_pdf(
          EXPORTING
            iv_xml_data   = lv_data
            iv_xdp_layout = ls_layout
            iv_locale     = 'en_US'
          IMPORTING
            ev_pdf        = rv_v_pdf ).

    CLEANUP.
        mc_duplicate_call = abap_false.
    ENDTRY.

  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~calculate.

    DATA lt_db_header TYPE STANDARD TABLE OF zd11_c_cust_inovice.
    lt_db_header = CORRESPONDING #( it_original_data ).

    LOOP AT lt_db_header ASSIGNING FIELD-SYMBOL(<fs_header>).

      IF line_exists( it_requested_calc_elements[ table_line = 'ATTACHMENT' ] )
         AND mc_duplicate_call IS INITIAL.

        TRY.
            <fs_header>-attachment = get_pdf(
                im_v_company_code = <fs_header>-companycode            "← ADD
                im_v_acc_inv      = <fs_header>-accountingdocument
                im_v_fiscal_year  = <fs_header>-fiscalyear ).

          CATCH cx_fp_fdp_error cx_fp_form_reader
                cx_fp_ads_util INTO DATA(lx_error).
            CLEAR <fs_header>-attachment.
        ENDTRY.

      ENDIF.

      <fs_header>-filename =
        |{ <fs_header>-accountingdocument ALPHA = OUT }_output.pdf|.
      <fs_header>-mimetype = 'application/pdf'.

    ENDLOOP.

    ct_calculated_data = CORRESPONDING #( lt_db_header ).

  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~get_calculation_info.
    INSERT to_upper( 'CompanyCode' )        INTO TABLE et_requested_orig_elements. "← ADD
    INSERT to_upper( 'AccountingDocument' ) INTO TABLE et_requested_orig_elements.
    INSERT to_upper( 'FiscalYear' )         INTO TABLE et_requested_orig_elements.
  ENDMETHOD.

ENDCLASS.
