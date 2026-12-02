*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class LCL_DOCUMENT definition ABSTRACT.

  public section.
  METHODS constructor
importing iv_id type i
          iv_customer type string
          iv_net_amount type p.
  METHODS get_customer returning value(r_value) type string.
  protected section.
  private section.
  DATA i_id type i.
  DATA i_customer type string.
  DATA i_net_amount type p length 8 decimals 2.

endclass.

class LCL_DOCUMENT implementation.

  method CONSTRUCTOR.
i_id = iv_id.
i_customer = iv_customer.
i_net_amount = iv_net_amount.
  endmethod.

  method GET_CUSTOMER.
r_value = i_customer.
  endmethod.

endclass.

class lcl_sales_order definition INHERITING FROM lcl_document.

  public section.
   METHODS constructor IMPORTING iv_id type i
                                 iv_customer type string
                                 iv_net_amount type p.
  protected section.
  private section.

endclass.

class lcl_sales_order implementation.
METHOD constructor.
super->constructor( iv_id = iv_id iv_customer = iv_customer iv_net_amount = iv_net_amount ).
ENDMETHOD.
endclass.
