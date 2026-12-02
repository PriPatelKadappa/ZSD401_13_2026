CLASS zcl_13_interfaces_03_alias DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_INTERFACES_03_ALIAS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

 DATA partner type ref to lif_partner.
 DATA rental type ref to lcl_rental.
 DATA carrier type ref to lcl_carrier.
   DATA bahn type ref to lcl_bahn.
rental = new #( iv_name = 'Kadappanavar Auto' ).

carrier = new #( iv_name = 'Kad Pats FLY' ).

bahn = new #( iv_name = 'DB Bhan' ).

"partner = new #( ) doesnt work since partner is not reference to type class but an interface

partner = rental.

out->write( 'Auto rental' ).
out->write( partner->get_name( ) ).
out->write( '-------------------' ).

partner = carrier.

out->write( 'Flug rental' ).
out->write( partner->get_name(  ) ).
out->write( '-------------------' ).

partner = bahn.

if partner is instance of lcl_bahn.
bahn = cast #( partner ).

out->write( 'bahn' ).
out->write( bahn->aha(  ) ).
out->write( '-------------------' ).

endif.



  ENDMETHOD.
ENDCLASS.
