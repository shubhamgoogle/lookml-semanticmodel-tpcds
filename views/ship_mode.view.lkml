# The name of this view in Looker is "Ship Mode"
view: ship_mode {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.ship_mode` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Sm Carrier" in Explore.

  dimension: sm_carrier {
    type: string
    sql: ${TABLE}.sm_carrier ;;
  }

  dimension: sm_code {
    type: string
    sql: ${TABLE}.sm_code ;;
  }

  dimension: sm_contract {
    type: string
    sql: ${TABLE}.sm_contract ;;
  }

  dimension: sm_ship_mode_id {
    type: string
    sql: ${TABLE}.sm_ship_mode_id ;;
  }

  dimension: sm_ship_mode_sk {
    type: number
    sql: ${TABLE}.sm_ship_mode_sk ;;
  }

  dimension: sm_type {
    type: string
    sql: ${TABLE}.sm_type ;;
  }
  measure: count {
    type: count
  }
}
