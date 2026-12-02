CLASS zcl_13_08_joins_innerjoin DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_08_JOINS_INNERJOIN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

"number 1 query

*  SELECT single FROM /dmo/carrier
*  fields carrier_id, name, currency_code
*  where carrier_id = 'LH'
*  into @data(ls_res).
*
*  out->write( ls_res ).

  "second query

*  select single from /dmo/connection
*  fields carrier_id, connection_id,
*  airport_from_id, airport_to_id where carrier_id = 'LH'
*  into @data(ls_res2) .

  "inner join example

*  SELECT  FROM /dmo/carrier
*  INNER JOIN /dmo/connection
*  ON /dmo/carrier~carrier_id = /dmo/connection~carrier_id
*  fields /dmo/carrier~carrier_id, /dmo/carrier~name AS carrier_name ,
*  /dmo/connection~airport_from_id, /dmo/connection~airport_to_id,
*  /dmo/carrier~currency_code AS currency_code
*  where currency_code = 'EUR'
*  into @data(ls_res).

*out->write( ls_res ).
*   ENDSELECT. " when no single is present

     SELECT  FROM /dmo/carrier AS a
  LEFT OUTER JOIN /dmo/connection AS b
  ON a~carrier_id = b~carrier_id
  fields a~carrier_id, a~name AS carrier_name , b~connection_id,
  b~airport_from_id, b~airport_to_id,
  a~currency_code AS currency_code
  where currency_code = 'EUR'
  into TABLE @DATA(ls_res).

out->write( ls_res ).

  ENDMETHOD.
ENDCLASS.
