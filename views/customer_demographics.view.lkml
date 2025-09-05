# The name of this view in Looker is "Customer Demographics"
view: customer_demographics {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.customer_demographics` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Cd Credit Rating" in Explore.

  dimension: cd_credit_rating {
    type: string
    sql: ${TABLE}.cd_credit_rating ;;
  }

  dimension: cd_demo_sk {
    type: number
    sql: ${TABLE}.cd_demo_sk ;;
  }

  dimension: cd_dep_college_count {
    type: number
    sql: ${TABLE}.cd_dep_college_count ;;
  }

  dimension: cd_dep_count {
    type: number
    sql: ${TABLE}.cd_dep_count ;;
  }

  dimension: cd_dep_employed_count {
    type: number
    sql: ${TABLE}.cd_dep_employed_count ;;
  }

  dimension: cd_education_status {
    type: string
    sql: ${TABLE}.cd_education_status ;;
  }

  dimension: cd_gender {
    type: string
    sql: ${TABLE}.cd_gender ;;
  }

  dimension: cd_marital_status {
    type: string
    sql: ${TABLE}.cd_marital_status ;;
  }

  dimension: cd_purchase_estimate {
    type: number
    sql: ${TABLE}.cd_purchase_estimate ;;
  }
  measure: count {
    type: count
  }
}
