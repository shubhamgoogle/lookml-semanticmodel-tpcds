# The name of this view in Looker is "Household Demographics"
view: household_demographics {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.household_demographics` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Hd Buy Potential" in Explore.

  dimension: hd_buy_potential {
    type: string
    sql: ${TABLE}.hd_buy_potential ;;
  }

  dimension: hd_demo_sk {
    type: number
    sql: ${TABLE}.hd_demo_sk ;;
  }

  dimension: hd_dep_count {
    type: number
    sql: ${TABLE}.hd_dep_count ;;
  }

  dimension: hd_income_band_sk {
    type: number
    sql: ${TABLE}.hd_income_band_sk ;;
  }

  dimension: hd_vehicle_count {
    type: number
    sql: ${TABLE}.hd_vehicle_count ;;
  }
  measure: count {
    type: count
  }
}
