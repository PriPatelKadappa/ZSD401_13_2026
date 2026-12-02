CLASS zcl_13_constr_lab DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_constr_lab IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  data document type ref to lcl_sales_order.
  document = new #( iv_id = 100 iv_customer = 'Muller' iv_net_amount = 3000 ).
out->write( document->get_customer(  ) ).
  ENDMETHOD.
ENDCLASS.
