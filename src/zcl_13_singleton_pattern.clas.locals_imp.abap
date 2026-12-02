CLASS lcl_connection DEFINITION CREATE PRIVATE. "for factory method create private remains. no new # outside the class

  PUBLIC SECTION.
    METHODS constructor
      IMPORTING
        airline_id     TYPE /dmo/carrier_id
        connection_num TYPE /dmo/connection_id
        from_airport   TYPE /dmo/airport_from_id
        toairport        TYPE /dmo/airport_to_id.

    METHODS get_attributes RETURNING VALUE(rt_result) TYPE string_table.

    CLASS-METHODS get_connections IMPORTING         "static factory method
                                            airlineid            TYPE /dmo/carrier_id
                                            connectionnum        TYPE /dmo/connection_id
                                  RETURNING VALUE(rv_connection) TYPE REF TO lcl_connection.

    CLASS-METHODS get_no_connections RETURNING VALUE(rv_count) TYPE i.

    CLASS-DATA gv_num_connection TYPE i.
  PROTECTED SECTION.

  PRIVATE SECTION.
    TYPES: BEGIN OF ts_instance,
           airline_id TYPE /dmo/carrier_id,
           connection_num type /dmo/connection_id,
           object type ref to lcl_connection,
           end of ts_instance,

           tt_instance type HASHED TABLE OF ts_instance
           with UNIQUE key airline_id connection_num.


    DATA: airline_id     TYPE /dmo/carrier_id,
          connection_num TYPE /dmo/connection_id,
          from_airport   TYPE /dmo/airport_from_id,
          to_airport     TYPE /dmo/airport_to_id.

          CLASS-DATA connection type tt_instance.

ENDCLASS.

CLASS lcl_connection IMPLEMENTATION.

  METHOD constructor.

    me->airline_id = airline_id.
    me->connection_num = connection_num.
    me->from_airport = from_airport.
    me->to_airport = toairport.

    gv_num_connection = gv_num_connection + 1.

  ENDMETHOD.



  METHOD get_connections.

    DATA fromAirport TYPE /dmo/airport_from_id.
    DATA toAirport TYPE /dmo/airport_to_id.

    IF NOT line_exists( connection[ airline_id = airlineid connection_num = connectionnum ] ).

    SELECT SINGLE FROM /dmo/connection
    FIELDS airport_from_id, airport_to_id
    WHERE carrier_id = @airlineid
    AND connection_id = @connectionnum
    INTO ( @fromAirport, @toAirport ).

    rv_connection = NEW #( airline_id = airlineid
                           connection_num = connectionnum
                           from_airport = fromairport
                           toairport = toairport ).

   DATA(new_instance) = VALUE ts_instance( airline_id = airlineid connection_num = connectionnum
   object = rv_connection ).

   INSERT new_instance into table connection.

   ELSE.

    rv_connection = connection[ airline_id = airlineid connection_num = connectionnum ]-object.

    endif.

  ENDMETHOD.

  METHOD get_no_connections.

  rv_count = gv_num_connection.

  ENDMETHOD.

  METHOD get_attributes.

  APPEND |airline: { me->airline_id }| to rt_result.
   APPEND |carrier id: { me->connection_num }| to rt_result.
    APPEND |from airport: { me->from_airport }| to rt_result.
     APPEND |to airport: { me->to_airport }| to rt_result.
     APPEND |-----------------------| to rt_result.

  ENDMETHOD.

ENDCLASS.
