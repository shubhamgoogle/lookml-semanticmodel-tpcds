# The name of this view in Looker is "Date Dim"
view: date_dim {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.date_dim` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "D Current Day" in Explore.

  dimension: d_current_day {
    type: string
    sql: ${TABLE}.d_current_day ;;
  }

  dimension: d_current_month {
    type: string
    sql: ${TABLE}.d_current_month ;;
  }

  dimension: d_current_quarter {
    type: string
    sql: ${TABLE}.d_current_quarter ;;
  }

  dimension: d_current_week {
    type: string
    sql: ${TABLE}.d_current_week ;;
  }

  dimension: d_current_year {
    type: string
    sql: ${TABLE}.d_current_year ;;
  }
  # Dates and timestamps can be represented in Looker using a dimension group of type: time.
  # Looker converts dates and timestamps to the specified timeframes within the dimension group.

  dimension_group: d {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.d_date ;;
  }

  dimension: d_date_id {
    type: string
    sql: ${TABLE}.d_date_id ;;
  }

  dimension: d_date_sk {
    type: number
    sql: ${TABLE}.d_date_sk ;;
  }

  dimension: d_day_name {
    type: string
    sql: ${TABLE}.d_day_name ;;
  }

  dimension: d_dom {
    type: number
    sql: ${TABLE}.d_dom ;;
  }

  dimension: d_dow {
    type: number
    sql: ${TABLE}.d_dow ;;
  }

  dimension: d_first_dom {
    type: number
    sql: ${TABLE}.d_first_dom ;;
  }

  dimension: d_following_holiday {
    type: string
    sql: ${TABLE}.d_following_holiday ;;
  }

  dimension: d_fy_quarter_seq {
    type: number
    sql: ${TABLE}.d_fy_quarter_seq ;;
  }

  dimension: d_fy_week_seq {
    type: number
    sql: ${TABLE}.d_fy_week_seq ;;
  }

  dimension: d_fy_year {
    type: number
    sql: ${TABLE}.d_fy_year ;;
  }

  dimension: d_holiday {
    type: string
    sql: ${TABLE}.d_holiday ;;
  }

  dimension: d_last_dom {
    type: number
    sql: ${TABLE}.d_last_dom ;;
  }

  dimension: d_month_seq {
    type: number
    sql: ${TABLE}.d_month_seq ;;
  }

  dimension: d_moy {
    type: number
    sql: ${TABLE}.d_moy ;;
  }

  dimension: d_qoy {
    type: number
    sql: ${TABLE}.d_qoy ;;
  }

  dimension: d_quarter_name {
    type: string
    sql: ${TABLE}.d_quarter_name ;;
  }

  dimension: d_quarter_seq {
    type: number
    sql: ${TABLE}.d_quarter_seq ;;
  }

  dimension: d_same_day_lq {
    type: number
    sql: ${TABLE}.d_same_day_lq ;;
  }

  dimension: d_same_day_ly {
    type: number
    sql: ${TABLE}.d_same_day_ly ;;
  }

  dimension: d_week_seq {
    type: number
    sql: ${TABLE}.d_week_seq ;;
  }

  dimension: d_weekend {
    type: string
    sql: ${TABLE}.d_weekend ;;
  }

  dimension: d_yr {
    type: number
    sql: ${TABLE}.d_year ;;
  }
  measure: count {
    type: count
    drill_fields: [d_day_name, d_quarter_name]
  }
}
