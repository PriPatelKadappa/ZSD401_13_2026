CLASS zcl_13_sum_aggregate DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_SUM_AGGREGATE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

SELECT FROm /dmo/connection
fields carrier_id,
MIN( distance ) AS min_distance,
MAX( distance ) AS max_distance,
SUM( distance ) AS sum_distance,
CAST( AVG( distance as fltp ) AS DEC ) AS avg_distance,
COUNT( * ) AS count,
count( DISTINCT airport_from_id ) AS count_dist_airpfrom


GROUP BY carrier_id


INTO TABLE @DATA(result_sitze).

out->write( result_sitze ).

  ENDMETHOD.
ENDCLASS.
