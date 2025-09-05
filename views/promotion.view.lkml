# The name of this view in Looker is "Promotion"
view: promotion {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.promotion` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "P Channel Catalog" in Explore.

  dimension: p_channel_catalog {
    type: string
    sql: ${TABLE}.p_channel_catalog ;;
  }

  dimension: p_channel_demo {
    type: string
    sql: ${TABLE}.p_channel_demo ;;
  }

  dimension: p_channel_details {
    type: string
    sql: ${TABLE}.p_channel_details ;;
  }

  dimension: p_channel_dmail {
    type: string
    sql: ${TABLE}.p_channel_dmail ;;
  }

  dimension: p_channel_email {
    type: string
    sql: ${TABLE}.p_channel_email ;;
  }

  dimension: p_channel_event {
    type: string
    sql: ${TABLE}.p_channel_event ;;
  }

  dimension: p_channel_press {
    type: string
    sql: ${TABLE}.p_channel_press ;;
  }

  dimension: p_channel_radio {
    type: string
    sql: ${TABLE}.p_channel_radio ;;
  }

  dimension: p_channel_tv {
    type: string
    sql: ${TABLE}.p_channel_tv ;;
  }

  dimension: p_cost {
    type: number
    sql: ${TABLE}.p_cost ;;
  }

  dimension: p_discount_active {
    type: string
    sql: ${TABLE}.p_discount_active ;;
  }

  dimension: p_end_date_sk {
    type: number
    sql: ${TABLE}.p_end_date_sk ;;
  }

  dimension: p_item_sk {
    type: number
    sql: ${TABLE}.p_item_sk ;;
  }

  dimension: p_promo_id {
    type: string
    sql: ${TABLE}.p_promo_id ;;
  }

  dimension: p_promo_name {
    type: string
    sql: ${TABLE}.p_promo_name ;;
  }

  dimension: p_promo_sk {
    type: number
    sql: ${TABLE}.p_promo_sk ;;
  }

  dimension: p_purpose {
    type: string
    sql: ${TABLE}.p_purpose ;;
  }

  dimension: p_response_target {
    type: number
    sql: ${TABLE}.p_response_target ;;
  }

  dimension: p_start_date_sk {
    type: number
    sql: ${TABLE}.p_start_date_sk ;;
  }
  measure: count {
    type: count
    drill_fields: [p_promo_name]
  }
}
