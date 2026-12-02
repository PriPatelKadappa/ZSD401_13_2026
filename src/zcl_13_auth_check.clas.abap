CLASS zcl_13_auth_check DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_13_AUTH_CHECK IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

Authority-check object '/dmo/trvl'
            id '/dmo/cntry' field 'DE'
            id 'actvt' field '03'.



  ENDMETHOD.
ENDCLASS.
