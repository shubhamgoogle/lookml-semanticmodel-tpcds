# The name of this view in Looker is "Web Page"
view: web_page {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.web_page` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Wp Access Date Sk" in Explore.

  dimension: wp_access_date_sk {
    type: number
    sql: ${TABLE}.wp_access_date_sk ;;
  }

  dimension: wp_autogen_flag {
    type: string
    sql: ${TABLE}.wp_autogen_flag ;;
  }

  dimension: wp_char_count {
    type: number
    sql: ${TABLE}.wp_char_count ;;
  }

  dimension: wp_creation_date_sk {
    type: number
    sql: ${TABLE}.wp_creation_date_sk ;;
  }

  dimension: wp_customer_sk {
    type: number
    sql: ${TABLE}.wp_customer_sk ;;
  }

  dimension: wp_image_count {
    type: number
    sql: ${TABLE}.wp_image_count ;;
  }

  dimension: wp_link_count {
    type: number
    sql: ${TABLE}.wp_link_count ;;
  }

  dimension: wp_max_ad_count {
    type: number
    sql: ${TABLE}.wp_max_ad_count ;;
  }
  # Dates and timestamps can be represented in Looker using a dimension group of type: time.
  # Looker converts dates and timestamps to the specified timeframes within the dimension group.

  dimension_group: wp_rec_end {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.wp_rec_end_date ;;
  }

  dimension_group: wp_rec_start {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.wp_rec_start_date ;;
  }

  dimension: wp_type {
    type: string
    sql: ${TABLE}.wp_type ;;
  }

  dimension: wp_url {
    type: string
    sql: ${TABLE}.wp_url ;;
  }

  dimension: wp_web_page_id {
    type: string
    sql: ${TABLE}.wp_web_page_id ;;
  }

  dimension: wp_web_page_sk {
    type: number
    sql: ${TABLE}.wp_web_page_sk ;;
  }
  measure: count {
    type: count
  }
}
