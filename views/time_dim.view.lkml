# The name of this view in Looker is "Time Dim"
view: time_dim {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.time_dim` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "T Am Pm" in Explore.

  dimension: t_am_pm {
    type: string
    sql: ${TABLE}.t_am_pm ;;
  }

  dimension: t_hour {
    type: number
    sql: ${TABLE}.t_hour ;;
  }

  dimension: t_meal_time {
    type: string
    sql: ${TABLE}.t_meal_time ;;
  }

  dimension: t_minute {
    type: number
    sql: ${TABLE}.t_minute ;;
  }

  dimension: t_second {
    type: number
    sql: ${TABLE}.t_second ;;
  }

  dimension: t_shift {
    type: string
    sql: ${TABLE}.t_shift ;;
  }

  dimension: t_sub_shift {
    type: string
    sql: ${TABLE}.t_sub_shift ;;
  }

  dimension: t_time {
    type: number
    sql: ${TABLE}.t_time ;;
  }

  dimension: t_time_id {
    type: string
    sql: ${TABLE}.t_time_id ;;
  }

  dimension: t_time_sk {
    type: number
    sql: ${TABLE}.t_time_sk ;;
  }
  measure: count {
    type: count
  }
}
