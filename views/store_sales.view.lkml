# The name of this view in Looker is "Store Sales"
view: store_sales {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.store_sales` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Ss Addr Sk" in Explore.

  dimension: ss_addr_sk {
    type: number
    sql: ${TABLE}.ss_addr_sk ;;
  }

  dimension: ss_cdemo_sk {
    type: number
    sql: ${TABLE}.ss_cdemo_sk ;;
  }

  dimension: ss_coupon_amt {
    type: number
    sql: ${TABLE}.ss_coupon_amt ;;
  }

  dimension: ss_customer_sk {
    type: number
    sql: ${TABLE}.ss_customer_sk ;;
  }

  dimension: ss_ext_discount_amt {
    type: number
    sql: ${TABLE}.ss_ext_discount_amt ;;
  }

  dimension: ss_ext_list_price {
    type: number
    sql: ${TABLE}.ss_ext_list_price ;;
  }

  dimension: ss_ext_sales_price {
    type: number
    sql: ${TABLE}.ss_ext_sales_price ;;
  }

  dimension: ss_ext_tax {
    type: number
    sql: ${TABLE}.ss_ext_tax ;;
  }

  dimension: ss_ext_wholesale_cost {
    type: number
    sql: ${TABLE}.ss_ext_wholesale_cost ;;
  }

  dimension: ss_hdemo_sk {
    type: number
    sql: ${TABLE}.ss_hdemo_sk ;;
  }

  dimension: ss_item_sk {
    type: number
    sql: ${TABLE}.ss_item_sk ;;
  }

  dimension: ss_list_price {
    type: number
    sql: ${TABLE}.ss_list_price ;;
  }

  dimension: ss_net_paid {
    type: number
    value_format_name: id
    sql: ${TABLE}.ss_net_paid ;;
  }

  dimension: ss_net_paid_inc_tax {
    type: number
    sql: ${TABLE}.ss_net_paid_inc_tax ;;
  }

  dimension: ss_net_profit {
    type: number
    sql: ${TABLE}.ss_net_profit ;;
  }

  dimension: ss_promo_sk {
    type: number
    sql: ${TABLE}.ss_promo_sk ;;
  }

  dimension: ss_quantity {
    type: number
    sql: ${TABLE}.ss_quantity ;;
  }

  dimension: ss_sales_price {
    type: number
    sql: ${TABLE}.ss_sales_price ;;
  }

  dimension: ss_sold_date_sk {
    type: number
    sql: ${TABLE}.ss_sold_date_sk ;;
  }

  dimension: ss_sold_time_sk {
    type: number
    sql: ${TABLE}.ss_sold_time_sk ;;
  }

  dimension: ss_store_sk {
    type: number
    sql: ${TABLE}.ss_store_sk ;;
  }

  dimension: ss_ticket_number {
    type: number
    sql: ${TABLE}.ss_ticket_number ;;
  }

  dimension: ss_wholesale_cost {
    type: number
    sql: ${TABLE}.ss_wholesale_cost ;;
  }
 # --- MEASURES --- #
  measure: count {
    type: count
    label: "Number of Sales Transactions"
    drill_fields: [ss_ticket_number, item.i_product_name, customer.c_first_name]
  }

  measure: total_sales_price {
    type: sum
    sql: ${TABLE}.ss_ext_sales_price ;;
    value_format_name: gbp_0
  }

  measure: total_net_profit {
    type: sum
    sql: ${TABLE}.ss_net_profit ;;
    value_format_name: gbp_0
  }

  measure: average_quantity {
    type: average
    sql: ${TABLE}.ss_quantity ;;
    value_format_name: decimal_2
  }
}
