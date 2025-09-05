# The name of this view in Looker is "Warehouse"
view: warehouse {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.warehouse` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "W City" in Explore.

  dimension: w_city {
    type: string
    sql: ${TABLE}.w_city ;;
  }

  dimension: w_country {
    type: string
    sql: ${TABLE}.w_country ;;
  }

  dimension: w_county {
    type: string
    sql: ${TABLE}.w_county ;;
  }

  dimension: w_gmt_offset {
    type: number
    sql: ${TABLE}.w_gmt_offset ;;
  }

  dimension: w_state {
    type: string
    sql: ${TABLE}.w_state ;;
  }

  dimension: w_street_name {
    type: string
    sql: ${TABLE}.w_street_name ;;
  }

  dimension: w_street_number {
    type: string
    sql: ${TABLE}.w_street_number ;;
  }

  dimension: w_street_type {
    type: string
    sql: ${TABLE}.w_street_type ;;
  }

  dimension: w_suite_number {
    type: string
    sql: ${TABLE}.w_suite_number ;;
  }

  dimension: w_warehouse_id {
    type: string
    sql: ${TABLE}.w_warehouse_id ;;
  }

  dimension: w_warehouse_name {
    type: string
    sql: ${TABLE}.w_warehouse_name ;;
  }

  dimension: w_warehouse_sk {
    type: number
    sql: ${TABLE}.w_warehouse_sk ;;
  }

  dimension: w_warehouse_sq_ft {
    type: number
    sql: ${TABLE}.w_warehouse_sq_ft ;;
  }

  dimension: w_zip {
    type: string
    sql: ${TABLE}.w_zip ;;
  }
  measure: count {
    type: count
    drill_fields: [w_warehouse_name, w_street_name]
  }
}
