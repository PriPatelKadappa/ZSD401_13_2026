CLASS zcl_13_sorted DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_SORTED IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

SELECT FROm /dmo/flight
fields carrier_id,
connection_id,
flight_date,
seats_max - seats_occupied AS Sitze

WHERE carrier_id = 'AA'

ORDER BY seats_max - seats_occupied DESCENDING,
flight_date ASCENDING

INTO TABLE @DATA(result_sitze).

out->write( result_sitze ).

  ENDMETHOD.
ENDCLASS.
