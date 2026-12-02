CLASS zcl_13_09_vergleich_zeitstamp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_09_VERGLEICH_ZEITSTAMP IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA utc_long1 type utclong.
  DATA utc_long2 type utclong.
  DATA utc_long3 type utclong VALUE '2026-11-01T12:41:20.2128'.
  DATA diff type decfloat34.

  utc_long1 = utclong_current(  ).
  utc_long2 = utclong_current(  ).
  utc_long2 = utclong_add( val = utc_long2 days = 0 hours = 1 ).

  diff = utclong_diff( high = utc_long2 low = utc_long1 ).


  out->write(  diff ).

  DATA(utc_current) = utclong_current(  ).

  DATA(lv_zone_demo) = cl_abap_context_info=>get_user_time_zone(  ).
  lv_zone_demo = 'UTC+1'.

  TRY.

  CONVERT UTCLONG utc_current time ZONE lv_zone_demo into date data(lv_date_demo)  TIME DATA(lv_time_demo)..
   out->write( lv_date_demo ).
      out->write( lv_time_demo ).

      CATCH cx_root.

ENDTRY.
*  var_utc = utclong_add( val = var_utc hours = + 1 ).
*
*  out->write( var_utc ).


  ENDMETHOD.
ENDCLASS.
