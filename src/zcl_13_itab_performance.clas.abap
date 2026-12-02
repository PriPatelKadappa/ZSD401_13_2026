CLASS zcl_13_itab_performance DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_ITAB_PERFORMANCE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

SELECT FROm /dmo/flight
fields * into table @data(itab).

sort itab by carrier_id connection_id.

delete adjacent duplicates from itab
comparing carrier_id connection_id.


out->write( itab ).

  ENDMETHOD.
ENDCLASS.
