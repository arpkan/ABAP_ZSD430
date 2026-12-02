CLASS zcl_10_parameter DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_10_PARAMETER IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    SELECT
      FROM z10_c_employeequeryp( p_target_curr = 'JPY'
                                 "p_date        = @sy-datum
                                 )
    FIELDS employeeid,
           firstname,
           lastname,
           departmentid,
           departmentdescription,
           assistantname,
           \_department\_head-lastname AS headname,
           monthlysalaryconverted,
           currencycode,
           companyaffiliation
      INTO TABLE @DATA(result).

    out->write( result ).

  ENDMETHOD.
ENDCLASS.
