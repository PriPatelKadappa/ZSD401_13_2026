CLASS zcl_13_itab_comprehension2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_ITAB_COMPREHENSION2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    TYPES: BEGIN OF st_connection,
*             carrier_id             TYPE /dmo/carrier_id,
*             connection_id          TYPE /dmo/connection_id,
*             departure_airport      TYPE /dmo/airport_id,
*             departure_airport_name TYPE /dmo/airport_name,
*           END OF st_connection.
*
*    TYPES tt_connection type STANDARD TABLE OF st_connection
*    with NON-UNIQUE KEY carrier_id connection_id.
*
*    DATA result_tab type tt_connection.
*
*    DATA connections type table of /dmo/connection.
*
*    DATA airports type table of /dmo/airport.
*
*    SELECT from /dmo/airport
*    FIELDS * INTO TABLE @airports.
*
*    SELECT from /dmo/connection
*    FIELDS * INTO TABLE @connections.
*
*    out->write( 'connection table' ).
*    out->write( '------------------------------------' ).
*    out->write( connections ).
*    out->write( ' ' ).
*
*    out->write( 'airport table' ).
*    out->write( '------------------------------------' ).
*    out->write( airports ).
*    out->write( ' ' ).
*
**    result_tab = CORRESPONDING #( connections ).
*
*
*    result_tab = VALUE #( FOR connection IN connections
*                           ( carrier_id = connection-carrier_id
*                             connection_id = connection-connection_id
*                             departure_airport = connection-airport_from_id
*                             departure_airport_name = airports[ airport_id = connection-airport_from_id ]-name
*                           )
*     ).
*
*
*    out->write( 'Result table' ).
*    out->write( '------------------------------------' ).
*    out->write( result_tab ).

TYPES: begin of st_results,
       occupied type /dmo/plane_seats_occupied,
       max type /dmo/plane_seats_max,
       end of st_results.

 DATA Flights TYPE TABLE OF /dmo/flight.

 SELECT FROM /dmo/flight
             FIELDS *
            INTO CORRESPONDING FIELDS OF TABLE @flights.


 DATA sum type i.

 sum = REDUCE #( INIT total = 0
                FOR line IN Flights
                next total += line-seats_occupied ).
out->write( flights ).
 out->write( sum ).

 DATA(result) = REDUCE st_results( init totals type st_results
                                    For line in flights
                                    next totals-occupied += line-seats_occupied
                                         totals-max += line-seats_max   ).
  out->write( result ).


  ENDMETHOD.
ENDCLASS.
