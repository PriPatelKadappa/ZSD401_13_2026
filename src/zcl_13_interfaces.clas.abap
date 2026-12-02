CLASS zcl_13_interfaces DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_INTERFACES IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

 DATA rental type ref to lcl_rental.
 DATA carrier type ref to lcl_carrier.

rental = new #( iv_name = 'Kadappanavar Auto' ).

carrier = new #( iv_name = 'Kad Pats FLY' ).

out->write( 'Auto rental' ).
out->write( rental->mv_name ).
out->write( '-------------------' ).

out->write( 'Flug rental' ).
out->write( carrier->mv_name ).
out->write( '-------------------' ).





  ENDMETHOD.
ENDCLASS.
