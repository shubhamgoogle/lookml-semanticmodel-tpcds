# The name of this view in Looker is "Income Band"
view: income_band {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.income_band` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Ib Income Band Sk" in Explore.

  dimension: ib_income_band_sk {
    type: number
    sql: ${TABLE}.ib_income_band_sk ;;
  }

  dimension: ib_lower_bound {
    type: number
    sql: ${TABLE}.ib_lower_bound ;;
  }

  dimension: ib_upper_bound {
    type: number
    sql: ${TABLE}.ib_upper_bound ;;
  }
  measure: count {
    type: count
  }
}
