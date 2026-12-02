CLASS zcl_13_itab_arbeitsbereich DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_ITAB_ARBEITSBEREICH IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

TYPES: BEGIN OF st_carrier,

       carrier_id type /dmo/carrier_id,
       currency_code type /dmo/carrier-currency_code,
       end of st_carrier.

       DATA carriers type standard table of st_carrier with non-unique key carrier_id.

       DATA carrier LIKE LINE OF carriers.

        carrier = value #( carrier_id = 'LH'
                            currency_code = 'EUR').
        APPEND carrier to carriers.
             carrier = value #( carrier_id = 'AA'
                            currency_code = 'EUR').
        APPEND carrier to carriers.
             carrier = value #( carrier_id = 'JFK'
                            currency_code = 'USD').
        APPEND carrier to carriers.
       FIELD-SYMBOLS <carrier> like line of carriers.

       loop at carriers ASSIGNING <carrier>.

       <carrier>-currency_code = 'USD'.

       endloop.

out->write( carriers ).





  ENDMETHOD.
ENDCLASS.
