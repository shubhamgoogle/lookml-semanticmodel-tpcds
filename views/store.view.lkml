# The name of this view in Looker is "Store"
view: store {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.store` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "S City" in Explore.

  dimension: s_city {
    type: string
    sql: ${TABLE}.s_city ;;
  }

  dimension: s_closed_date_sk {
    type: number
    sql: ${TABLE}.s_closed_date_sk ;;
  }

  dimension: s_company_id {
    type: number
    sql: ${TABLE}.s_company_id ;;
  }

  dimension: s_company_name {
    type: string
    sql: ${TABLE}.s_company_name ;;
  }

  dimension: s_country {
    type: string
    sql: ${TABLE}.s_country ;;
  }

  dimension: s_county {
    type: string
    sql: ${TABLE}.s_county ;;
  }

  dimension: s_division_id {
    type: number
    sql: ${TABLE}.s_division_id ;;
  }

  dimension: s_division_name {
    type: string
    sql: ${TABLE}.s_division_name ;;
  }

  dimension: s_floor_space {
    type: number
    sql: ${TABLE}.s_floor_space ;;
  }

  dimension: s_geography_class {
    type: string
    sql: ${TABLE}.s_geography_class ;;
  }

  dimension: s_gmt_offset {
    type: number
    sql: ${TABLE}.s_gmt_offset ;;
  }

  dimension: s_hours {
    type: string
    sql: ${TABLE}.s_hours ;;
  }

  dimension: s_manager {
    type: string
    sql: ${TABLE}.s_manager ;;
  }

  dimension: s_market_desc {
    type: string
    sql: ${TABLE}.s_market_desc ;;
  }

  dimension: s_market_id {
    type: number
    sql: ${TABLE}.s_market_id ;;
  }

  dimension: s_market_manager {
    type: string
    sql: ${TABLE}.s_market_manager ;;
  }

  dimension: s_number_employees {
    type: number
    sql: ${TABLE}.s_number_employees ;;
  }
  # Dates and timestamps can be represented in Looker using a dimension group of type: time.
  # Looker converts dates and timestamps to the specified timeframes within the dimension group.

  dimension_group: s_rec_end {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.s_rec_end_date ;;
  }

  dimension_group: s_rec_start {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.s_rec_start_date ;;
  }

  dimension: s_state {
    type: string
    sql: ${TABLE}.s_state ;;
  }

  dimension: s_store_id {
    type: string
    sql: ${TABLE}.s_store_id ;;
  }

  dimension: s_store_name {
    type: string
    sql: ${TABLE}.s_store_name ;;
  }

  dimension: s_store_sk {
    type: number
    sql: ${TABLE}.s_store_sk ;;
  }

  dimension: s_street_name {
    type: string
    sql: ${TABLE}.s_street_name ;;
  }

  dimension: s_street_number {
    type: string
    sql: ${TABLE}.s_street_number ;;
  }

  dimension: s_street_type {
    type: string
    sql: ${TABLE}.s_street_type ;;
  }

  dimension: s_suite_number {
    type: string
    sql: ${TABLE}.s_suite_number ;;
  }

  dimension: s_tax_precentage {
    type: number
    sql: ${TABLE}.s_tax_precentage ;;
  }

  dimension: s_zip {
    type: string
    sql: ${TABLE}.s_zip ;;
  }
  measure: count {
    type: count
    drill_fields: [s_division_name, s_company_name, s_store_name, s_street_name]
  }
}
