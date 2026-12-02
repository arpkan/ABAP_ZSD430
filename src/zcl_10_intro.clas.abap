CLASS zcl_10_intro DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_10_INTRO IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA var TYPE /lrn/s4d430_ind.          " any valid type

    SELECT FROM /lrn/s4d430_ind_cds_view    " or the table /lrn/s4d430_ind
         FIELDS *
           INTO TABLE @DATA(result).

    out->write( result ).

  ENDMETHOD.
ENDCLASS.
