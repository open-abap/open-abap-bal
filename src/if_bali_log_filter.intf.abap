INTERFACE if_bali_log_filter PUBLIC.
* The exact scalar and table types of these signatures are not verified.
  TYPES ty_subobjects TYPE STANDARD TABLE OF if_bali_header_setter=>ty_subobject WITH DEFAULT KEY.
  TYPES ty_external_ids TYPE STANDARD TABLE OF if_bali_header_setter=>ty_external_id WITH DEFAULT KEY.
  TYPES ty_users TYPE STANDARD TABLE OF if_bali_header_getter=>ty_log_user WITH DEFAULT KEY.

  METHODS set_descriptor
    IMPORTING
      object                    TYPE if_bali_header_setter=>ty_object OPTIONAL
      subobject                 TYPE if_bali_header_setter=>ty_subobject OPTIONAL
      subobject_table           TYPE ty_subobjects OPTIONAL
      external_id               TYPE if_bali_header_setter=>ty_external_id OPTIONAL
      external_id_table         TYPE ty_external_ids OPTIONAL
    RETURNING VALUE(new_filter) TYPE REF TO if_bali_log_filter
    RAISING cx_bali_runtime.

  METHODS set_create_info
    IMPORTING
      user                      TYPE if_bali_header_getter=>ty_log_user OPTIONAL
      user_table                TYPE ty_users OPTIONAL
    RETURNING VALUE(new_filter) TYPE REF TO if_bali_log_filter.

  METHODS set_time_interval
    IMPORTING
      start_time                TYPE utclong
      end_time                  TYPE utclong
    RETURNING VALUE(new_filter) TYPE REF TO if_bali_log_filter.

  METHODS set_maximum_log_number
    IMPORTING max_log_number    TYPE i
    RETURNING VALUE(new_filter) TYPE REF TO if_bali_log_filter.
ENDINTERFACE.
