CLASS cl_bali_log_filter DEFINITION PUBLIC CREATE PRIVATE.
  PUBLIC SECTION.
    INTERFACES if_bali_log_filter.
    CLASS-METHODS create RETURNING VALUE(filter) TYPE REF TO if_bali_log_filter.
ENDCLASS.

CLASS cl_bali_log_filter IMPLEMENTATION.
  METHOD create.
    CREATE OBJECT filter TYPE cl_bali_log_filter.
  ENDMETHOD.

  METHOD if_bali_log_filter~set_descriptor.
    new_filter = me.
  ENDMETHOD.

  METHOD if_bali_log_filter~set_create_info.
    new_filter = me.
  ENDMETHOD.

  METHOD if_bali_log_filter~set_time_interval.
    new_filter = me.
  ENDMETHOD.

  METHOD if_bali_log_filter~set_maximum_log_number.
    new_filter = me.
  ENDMETHOD.
ENDCLASS.
