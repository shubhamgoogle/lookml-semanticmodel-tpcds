# The name of this view in Looker is "Inventory"
view: inventory {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.inventory` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Inv Date Sk" in Explore.

  dimension: inv_date_sk {
    type: number
    sql: ${TABLE}.inv_date_sk ;;
  }

  dimension: inv_item_sk {
    type: number
    sql: ${TABLE}.inv_item_sk ;;
  }

  dimension: inv_quantity_on_hand {
    type: number
    sql: ${TABLE}.inv_quantity_on_hand ;;
  }

  dimension: inv_warehouse_sk {
    type: number
    sql: ${TABLE}.inv_warehouse_sk ;;
  }
  measure: count {
    type: count
  }
}
