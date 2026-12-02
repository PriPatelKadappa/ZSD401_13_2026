CLASS zcl_13_11_characterfields DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_11_CHARACTERFIELDS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



out->write( 'employee' ).
out->write( text-001 ).

out->write( 'boss'(mng) ). "only 3 letters allowed


  ENDMETHOD.
ENDCLASS.
