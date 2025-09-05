# Define the database connection to be used for this model.
connection: "tpcds"

# include all the views
include: "/views/**/*.view.lkml"

# Datagroups define a caching policy for an Explore. To learn more,
# use the Quick Help panel on the right to see documentation.

datagroup: tpcds_model_default_datagroup {
  # sql_trigger: SELECT MAX(id) FROM etl_log;;
  max_cache_age: "1 hour"
}

persist_with: tpcds_model_default_datagroup

# Explores allow you to join together different views (database tables) based on the
# relationships between fields. By joining a view into an Explore, you make those
# fields available to users for data analysis.
# Explores should be purpose-built for specific use cases.

# To see the Explore you’re building, navigate to the Explore menu and select an Explore under "Tpcds Model"

# To create more sophisticated Explores that involve multiple views, you can use the join parameter.
# Typically, join parameters require that you define the join type, join relationship, and a sql_on clause.
# Each joined view also needs to define a primary key.

explore: customer {}

explore: customer_demographics {}

explore: catalog_page {}

explore: catalog_sales {}

explore: customer_address {}

explore: date_dim {}

explore: call_center {}

explore: catalog_returns {}

explore: income_band {}

explore: item {}

explore: household_demographics {}

explore: ship_mode {}

explore: inventory {}

explore: promotion {}

explore: reason {}

explore: store {}

explore: store_returns {}

explore: store_sales {
  label: "Store Sales Analysis"
  description: "Analysis of sales transactions from physical stores."
# --- JOINS --- #

  join: date_dim {
    type: left_outer
    relationship: many_to_one
    # Joining on the date the item was sold
    sql_on: ${store_sales.ss_sold_date_sk} = ${date_dim.d_date_sk} ;;
  }

  join: customer {
    type: left_outer
    relationship: many_to_one
    sql_on: ${store_sales.ss_customer_sk} = ${customer.c_customer_sk} ;;
  }

  join: item {
    type: left_outer
    relationship: many_to_one
    sql_on: ${store_sales.ss_item_sk} = ${item.i_item_sk} ;;
  }

  join: store {
    type: left_outer
    relationship: many_to_one
    sql_on: ${store_sales.ss_store_sk} = ${store.s_store_sk} ;;
  }

  join: customer_address {
    type: left_outer
    relationship: many_to_one
    # Note: Joins can be chained
    sql_on: ${store_sales.ss_addr_sk} = ${customer_address.ca_address_sk} ;;
  }

  join: promotion {
    type: left_outer
    relationship: many_to_one
    sql_on: ${store_sales.ss_promo_sk} = ${promotion.p_promo_sk} ;;
  }
}

explore: time_dim {}

explore: warehouse {}

explore: web_returns {}

explore: web_page {}

explore: web_sales {}

explore: web_site {}
