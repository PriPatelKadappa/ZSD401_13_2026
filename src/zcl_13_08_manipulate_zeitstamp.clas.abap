CLASS zcl_13_08_manipulate_zeitstamp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_08_MANIPULATE_ZEITSTAMP IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA var_utc type utclong.

  var_utc = utclong_current(  ).

  out->write(  var_utc ).

  var_utc = utclong_add( val = var_utc hours = + 1 ).

  out->write( var_utc ).


  ENDMETHOD.
ENDCLASS.
