# The name of this view in Looker is "Catalog Page"
view: catalog_page {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: `tpc_ds_10GB.catalog_page` ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Cp Catalog Number" in Explore.

  dimension: cp_catalog_number {
    type: number
    sql: ${TABLE}.cp_catalog_number ;;
  }

  dimension: cp_catalog_page_id {
    type: string
    sql: ${TABLE}.cp_catalog_page_id ;;
  }

  dimension: cp_catalog_page_number {
    type: number
    sql: ${TABLE}.cp_catalog_page_number ;;
  }

  dimension: cp_catalog_page_sk {
    type: number
    sql: ${TABLE}.cp_catalog_page_sk ;;
  }

  dimension: cp_department {
    type: string
    sql: ${TABLE}.cp_department ;;
  }

  dimension: cp_description {
    type: string
    sql: ${TABLE}.cp_description ;;
  }

  dimension: cp_end_date_sk {
    type: number
    sql: ${TABLE}.cp_end_date_sk ;;
  }

  dimension: cp_start_date_sk {
    type: number
    sql: ${TABLE}.cp_start_date_sk ;;
  }

  dimension: cp_type {
    type: string
    sql: ${TABLE}.cp_type ;;
  }
  measure: count {
    type: count
  }
}
