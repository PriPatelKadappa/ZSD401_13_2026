*class lcl_partner definition.
*
*  public section.
*  protected section.
*  private section.
*
*endclass.
*
*class lcl_partner implementation.
*
*endclass.

class lcl_rental definition.

  public section.
  METHODS constructor importing iv_name type string.
    DATA mv_name TYPE string.
  protected section.

  private section.


endclass.

class lcl_rental implementation.

  method constructor.
    mv_name = iv_name.
  endmethod.

endclass.

class lcl_carrier definition.

  public section.
  METHODS constructor importing iv_name type string.
  DATA mv_name TYPE string.

  protected section.
  private section.

endclass.

class lcl_carrier implementation.

  method constructor.
  mv_name = iv_name.
  endmethod.

endclass.
