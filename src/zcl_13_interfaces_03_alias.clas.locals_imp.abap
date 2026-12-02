INTERFACE lif_partner. "lif - local interface shortform
    METHODS get_name returning value(rv_name) type string.
ENDINTERFACE.

class lcl_rental definition.

  public section.

  INTERFACES lif_partner.
  ALIASES aha for lif_partner~get_name.
  METHODS constructor importing iv_name type string.
    DATA mv_name TYPE string.
  protected section.

  private section.


endclass.

class lcl_rental implementation.

  method constructor.
    mv_name = iv_name.
  endmethod.

  method lif_partner~get_name.
rv_name = mv_name.
  endmethod.

endclass.

class lcl_carrier definition.

  public section.
  INTERFACES lif_partner.
  METHODS constructor importing iv_name type string.
  DATA mv_name TYPE string.

  protected section.
  private section.

endclass.

class lcl_carrier implementation.

  method constructor.
  mv_name = iv_name.
  endmethod.

  method lif_partner~get_name.
    rv_name = mv_name.
  endmethod.

endclass.

class lcl_Bahn definition.

  public section.

  INTERFACES lif_partner.
  ALIASES aha for lif_partner~get_name.
  METHODS constructor importing iv_name type string.
    DATA mv_name TYPE string.

  protected section.
  private section.

endclass.

class lcl_Bahn implementation.

  method constructor.
    mv_name = iv_name.
  endmethod.

  method lif_partner~get_name.
    rv_name = mv_name.
  endmethod.

endclass.
