# The name of this view in Looker is "Item"
view: item {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.item` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "I Brand" in Explore.

  dimension: i_brand {
    type: string
    sql: ${TABLE}.i_brand ;;
  }

  dimension: i_brand_id {
    type: number
    sql: ${TABLE}.i_brand_id ;;
  }

  dimension: i_category {
    type: string
    sql: ${TABLE}.i_category ;;
  }

  dimension: i_category_id {
    type: number
    sql: ${TABLE}.i_category_id ;;
  }

  dimension: i_class {
    type: string
    sql: ${TABLE}.i_class ;;
  }

  dimension: i_class_id {
    type: number
    sql: ${TABLE}.i_class_id ;;
  }

  dimension: i_color {
    type: string
    sql: ${TABLE}.i_color ;;
  }

  dimension: i_container {
    type: string
    sql: ${TABLE}.i_container ;;
  }

  dimension: i_current_price {
    type: number
    sql: ${TABLE}.i_current_price ;;
  }

  dimension: i_formulation {
    type: string
    sql: ${TABLE}.i_formulation ;;
  }

  dimension: i_item_desc {
    type: string
    sql: ${TABLE}.i_item_desc ;;
  }

  dimension: i_item_id {
    type: string
    sql: ${TABLE}.i_item_id ;;
  }

  dimension: i_item_sk {
    type: number
    sql: ${TABLE}.i_item_sk ;;
  }

  dimension: i_manager_id {
    type: number
    sql: ${TABLE}.i_manager_id ;;
  }

  dimension: i_manufact {
    type: string
    sql: ${TABLE}.i_manufact ;;
  }

  dimension: i_manufact_id {
    type: number
    sql: ${TABLE}.i_manufact_id ;;
  }

  dimension: i_product_name {
    type: string
    sql: ${TABLE}.i_product_name ;;
  }
  # Dates and timestamps can be represented in Looker using a dimension group of type: time.
  # Looker converts dates and timestamps to the specified timeframes within the dimension group.

  dimension_group: i_rec_end {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.i_rec_end_date ;;
  }

  dimension_group: i_rec_start {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.i_rec_start_date ;;
  }

  dimension: i_size {
    type: string
    sql: ${TABLE}.i_size ;;
  }

  dimension: i_units {
    type: string
    sql: ${TABLE}.i_units ;;
  }

  dimension: i_wholesale_cost {
    type: number
    sql: ${TABLE}.i_wholesale_cost ;;
  }
  measure: count {
    type: count
    drill_fields: [i_product_name]
  }
}
