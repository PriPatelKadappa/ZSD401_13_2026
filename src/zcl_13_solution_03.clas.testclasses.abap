CLASS ltcl_ DEFINITION FINAL FOR TESTING
  DURATION LONG
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    METHODS:
      test_find_cargo_flight FOR TESTING RAISING cx_static_check.
ENDCLASS.


CLASS ltcl_ IMPLEMENTATION.

  METHOD test_find_cargo_flight.

    SELECT SINGLE
    FROM /lrn/cargoflight
    FIELDS carrier_id, connection_id, flight_date,
    airport_from_id, airport_to_id
    INTO @DATA(some_flight_data).

    IF sy-subrc <> 0.
      cl_abap_unit_assert=>fail( 'No data in /lrn/cargoflight' ).
    ENDIF.

    TRY.

        DATA(carrier) = NEW lcl_carrier( i_carrier_id = some_flight_data-carrier_id  ).

      CATCH cx_abap_invalid_value.
        cl_abap_unit_assert=>fail( 'instantiation of lcl carrier failed' ).

    ENDTRY.

    carrier->find_cargo_flight(
    EXPORTING
    i_airport_from_id = some_flight_data-airport_from_id
    i_airport_to_id = some_flight_data-airport_to_id
    i_from_date = some_flight_data-flight_date
    i_cargo = 1
    IMPORTING
    e_flight = DATA(flight)
    e_days_later = DATA(dayslator)
    ).

    cl_abap_unit_assert=>assert_bound(
    act = flight
    msg = 'Method find_cargo_flight doesnt return a result' ).

    cl_abap_unit_assert=>assert_equals(
    act = dayslator
    exp = 0
    msg = 'Method find_cargo_flight is returning wrong result' ).


  ENDMETHOD.

ENDCLASS.
