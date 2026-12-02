CLASS zcl_13_factory_methods DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_FACTORY_METHODS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

DATA connection type ref to lcl_connection.
data t_connections type table of ref to lcl_connection.
data gv_count type i.

*connection = NEW #(  ).  "doesnt work with factory method

connection = lcl_connection=>get_connections( airlineid = 'LH' connectionnum = '0400' ).

append connection to t_connections.

connection = lcl_connection=>get_connections( airlineid = 'LH' connectionnum = '0400' ).

append connection to t_connections.

loop at t_connections into connection.

out->write( connection->get_attributes( ) ).

endloop.

out->write( |There are now| && lcl_connection=>get_no_connections(  ) && |instances| ).



  ENDMETHOD.
ENDCLASS.
