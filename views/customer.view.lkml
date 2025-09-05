# The name of this view in Looker is "Customer"
view: customer {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.customer` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "C Birth Country" in Explore.

  dimension: c_birth_country {
    type: string
    sql: ${TABLE}.c_birth_country ;;
  }

  dimension: c_birth_day {
    type: number
    sql: ${TABLE}.c_birth_day ;;
  }

  dimension: c_birth_month {
    type: number
    sql: ${TABLE}.c_birth_month ;;
  }

  dimension: c_birth_year {
    type: number
    sql: ${TABLE}.c_birth_year ;;
  }

  dimension: c_current_addr_sk {
    type: number
    sql: ${TABLE}.c_current_addr_sk ;;
  }

  dimension: c_current_cdemo_sk {
    type: number
    sql: ${TABLE}.c_current_cdemo_sk ;;
  }

  dimension: c_current_hdemo_sk {
    type: number
    sql: ${TABLE}.c_current_hdemo_sk ;;
  }

  dimension: c_customer_id {
    type: string
    sql: ${TABLE}.c_customer_id ;;
  }

  dimension: c_customer_sk {
    type: number
    sql: ${TABLE}.c_customer_sk ;;
  }

  dimension: c_email_address {
    type: string
    sql: ${TABLE}.c_email_address ;;
  }

  dimension: c_first_name {
    type: string
    sql: ${TABLE}.c_first_name ;;
  }

  dimension: c_first_sales_date_sk {
    type: number
    sql: ${TABLE}.c_first_sales_date_sk ;;
  }

  dimension: c_first_shipto_date_sk {
    type: number
    sql: ${TABLE}.c_first_shipto_date_sk ;;
  }

  dimension: c_last_name {
    type: string
    sql: ${TABLE}.c_last_name ;;
  }

  dimension: c_last_review_date {
    type: string
    sql: ${TABLE}.c_last_review_date ;;
  }

  dimension: c_login {
    type: string
    sql: ${TABLE}.c_login ;;
  }

  dimension: c_preferred_cust_flag {
    type: string
    sql: ${TABLE}.c_preferred_cust_flag ;;
  }

  dimension: c_salutation {
    type: string
    sql: ${TABLE}.c_salutation ;;
  }
  measure: count {
    type: count
    drill_fields: [c_first_name, c_last_name]
  }
}
