CLASS zcl_13_06_datatypes DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_06_datatypes IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA gv_num type i.
  gv_num = 2147863216.
  gv_num = gv_num + 1.

  out->write( gv_num ).
  ENDMETHOD.
ENDCLASS.
