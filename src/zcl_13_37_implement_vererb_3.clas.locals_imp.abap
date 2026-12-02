*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_fahrzeuge definition.

  public section.

   TYPES: Begin OF fs_attribute,                              " Lokale Struktur erstellt
          fahrzeugdaten TYPE string,
          wert TYPE string,
          END OF fs_attribute.

   TYPES ft_attribute TYPE SORTED TABLE OF fs_attribute       " Lokale ITAB erstellt
                      WITH UNIQUE KEY fahrzeugdaten.

   METHODS constructor                                        " Constructor Methode erstellt
     IMPORTING
       i_hersteller TYPE string
       i_typ TYPE string
       i_ps  TYPE i.

    METHODS get_attributes RETURNING VALUE(rt_attribute) TYPE ft_attribute.



  protected section.
  private section.

  DATA hersteller TYPE string.
  DATA typ        TYPE string.
  DATA ps         TYPE i.

endclass.

class lcl_fahrzeuge implementation.

  method constructor.

    me->hersteller = i_hersteller.
    me->typ = i_typ.
    me->ps  = i_ps.

  endmethod.

  method get_attributes.

     rt_attribute = value #( ( fahrzeugdaten = 'Hersteller'   wert = hersteller )
                             ( fahrzeugdaten = 'Typ'          wert = typ        )
                             ( fahrzeugdaten = 'PS'           wert = ps         ) ).

  endmethod.

endclass.

class lcl_lkw DEFINITION INHERITING FROM lcl_fahrzeuge.    " LKW erbt alles aus der Oberklasse

PUBLIC SECTION.

  TYPES ty_ladung type p decimals 3 LENGTH 15.
  METHODS constructor
    IMPORTING
      i_hersteller TYPE string
      i_typ TYPE string
      i_ps TYPE i
      i_ladung TYPE ty_ladung.

    METHODS get_attributes REDEFINITION.

PRIVATE SECTION.

DATA ladung type p decimals 3.

endclass.

class lcl_lkw IMPLEMENTATION.

  METHOD constructor.

    super->constructor( i_hersteller = i_hersteller i_typ = i_typ i_ps = i_ps ).

    me->ladung = i_ladung.

  ENDMETHOD.


  METHOD get_attributes.

rt_attribute = super->get_attributes(  ).

rt_attribute = VALUE #( BASE rt_attribute ( fahrzeugdaten = 'Ladung' wert = ladung ) ).


  ENDMETHOD.

endclass.










