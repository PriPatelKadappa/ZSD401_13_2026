CLASS zcl_13_08_joins_geschachtelt DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_08_JOINS_GESCHACHTELT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

SELECT FROM ( /dmo/carrier as a
left outer join /dmo/connection as b
on a~carrier_id = b~carrier_id )

left outer join /dmo/airport as air
on b~airport_from_id = air~airport_id

fields a~carrier_id,
a~name as carrier_name,
connection_id,
airport_from_id,
airport_to_id,
currency_code

where a~currency_code = 'EUR'

into table @DATA(ls_res).

out->write( ls_res ).

  ENDMETHOD.
ENDCLASS.
