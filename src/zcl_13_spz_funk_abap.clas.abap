CLASS zcl_13_spz_funk_abap DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_SPZ_FUNK_ABAP IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

SELECT  FROM /dmo/travel
fields begin_date,
end_date,
is_valid( begin_date ) as date_begin,
add_days( begin_date, 7 ) as add_7_days,
add_months( begin_date, 2 ) as add_2months,
days_between( begin_date, end_date ) as duration,
extract_month( begin_date ) as month,
dayname( begin_date ) as day

where days_between( begin_date, end_date ) > 10

into table @DATA(result).

out->write( result ).



  ENDMETHOD.
ENDCLASS.
