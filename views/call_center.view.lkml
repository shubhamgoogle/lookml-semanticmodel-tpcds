# The name of this view in Looker is "Call Center"
view: call_center {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.call_center` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Cc Call Center ID" in Explore.

  dimension: cc_call_center_id {
    type: string
    description: "Unique identifier for the call center."
    sql: ${TABLE}.cc_call_center_id ;;
  }

  dimension: cc_call_center_sk {
    type: number
    description: "Primary key for the call center dimension table."
    sql: ${TABLE}.cc_call_center_sk ;;
  }

  dimension: cc_city {
    type: string
    description: "City where the call center is located."
    sql: ${TABLE}.cc_city ;;
  }

  dimension: cc_class {
    type: string
    description: "Class of the call center."
    sql: ${TABLE}.cc_class ;;
  }

  dimension: cc_closed_date_sk {
    type: number
    description: "Foreign key to the date dimension table indicating the date the call center closed."
    sql: ${TABLE}.cc_closed_date_sk ;;
  }

  dimension: cc_company {
    type: number
    description: "Company number the call center belongs to."
    sql: ${TABLE}.cc_company ;;
  }

  dimension: cc_company_name {
    type: string
    description: "Name of the company the call center belongs to."
    sql: ${TABLE}.cc_company_name ;;
  }

  dimension: cc_country {
    type: string
    description: "Country where the call center is located."
    sql: ${TABLE}.cc_country ;;
  }

  dimension: cc_county {
    type: string
    description: "County where the call center is located."
    sql: ${TABLE}.cc_county ;;
  }

  dimension: cc_division {
    type: number
    description: "Division number the call center belongs to."
    sql: ${TABLE}.cc_division ;;
  }

  dimension: cc_division_name {
    type: string
    description: "Name of the division the call center belongs to."
    sql: ${TABLE}.cc_division_name ;;
  }

  dimension: cc_employees {
    type: number
    description: "Number of employees working at the call center."
    sql: ${TABLE}.cc_employees ;;
  }

  dimension: cc_gmt_offset {
    type: number
    description: "GMT offset for the call center's location."
    sql: ${TABLE}.cc_gmt_offset ;;
  }

  dimension: cc_hours {
    type: string
    description: "Operating hours of the call center."
    sql: ${TABLE}.cc_hours ;;
  }

  dimension: cc_manager {
    type: string
    description: "Name of the manager for the call center."
    sql: ${TABLE}.cc_manager ;;
  }

  dimension: cc_market_manager {
    type: string
    description: "Name of the market manager for the call center."
    sql: ${TABLE}.cc_market_manager ;;
  }

  dimension: cc_mkt_class {
    type: string
    description: "Market class of the call center."
    sql: ${TABLE}.cc_mkt_class ;;
  }

  dimension: cc_mkt_desc {
    type: string
    description: "Description of the market the call center serves."
    sql: ${TABLE}.cc_mkt_desc ;;
  }

  dimension: cc_mkt_id {
    type: number
    description: "Market ID for the call center."
    sql: ${TABLE}.cc_mkt_id ;;
  }

  dimension: cc_name {
    type: string
    description: "Name of the call center."
    sql: ${TABLE}.cc_name ;;
  }

  dimension: cc_open_date_sk {
    type: number
    description: "Foreign key to the date dimension table indicating the date the call center opened."
    sql: ${TABLE}.cc_open_date_sk ;;
  }
  # Dates and timestamps can be represented in Looker using a dimension group of type: time.
  # Looker converts dates and timestamps to the specified timeframes within the dimension group.

  dimension_group: cc_rec_end {
    type: time
    description: "Date the call center record became inactive."
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.cc_rec_end_date ;;
  }

  dimension_group: cc_rec_start {
    type: time
    description: "Date the call center record became active."
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.cc_rec_start_date ;;
  }

  dimension: cc_sq_ft {
    type: number
    description: "Square footage of the call center."
    sql: ${TABLE}.cc_sq_ft ;;
  }

  dimension: cc_state {
    type: string
    description: "State where the call center is located."
    sql: ${TABLE}.cc_state ;;
  }

  dimension: cc_street_name {
    type: string
    description: "Street name of the call center's address."
    sql: ${TABLE}.cc_street_name ;;
  }

  dimension: cc_street_number {
    type: string
    description: "Street number of the call center's address."
    sql: ${TABLE}.cc_street_number ;;
  }

  dimension: cc_street_type {
    type: string
    description: "Street type of the call center's address."
    sql: ${TABLE}.cc_street_type ;;
  }

  dimension: cc_suite_number {
    type: string
    description: "Suite number of the call center's address."
    sql: ${TABLE}.cc_suite_number ;;
  }

  dimension: cc_tax_percentage {
    type: number
    description: "Tax percentage applicable to the call center."
    sql: ${TABLE}.cc_tax_percentage ;;
  }

  dimension: cc_zip {
    type: string
    description: "Zip code of the call center's address."
    sql: ${TABLE}.cc_zip ;;
  }
  measure: count {
    type: count
    drill_fields: [cc_division_name, cc_street_name, cc_name, cc_company_name]
  }
}
