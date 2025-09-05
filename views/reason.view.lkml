# The name of this view in Looker is "Reason"
view: reason {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.reason` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "R Reason Desc" in Explore.

  dimension: r_reason_desc {
    type: string
    sql: ${TABLE}.r_reason_desc ;;
  }

  dimension: r_reason_id {
    type: string
    sql: ${TABLE}.r_reason_id ;;
  }

  dimension: r_reason_sk {
    type: number
    sql: ${TABLE}.r_reason_sk ;;
  }
  measure: count {
    type: count
  }
}
