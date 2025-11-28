# Define the database connection to be used for this model.
connection: "database"

# include all the views
include: "/views/**/*.view.lkml"

# Datagroups define a caching policy for an Explore. To learn more,
# use the Quick Help panel on the right to see documentation.

datagroup: Manik_Model_default_datagroup {
  # sql_trigger: SELECT MAX(id) FROM etl_log;;
  max_cache_age: "1 hour"
}

persist_with: Manik_Model_default_datagroup

# Explores allow you to join together different views (database tables) based on the
# relationships between fields. By joining a view into an Explore, you make those
# fields available to users for data analysis.
# Explores should be purpose-built for specific use cases.

# To see the Explore you’re building, navigate to the Explore menu and select an Explore under "Manik Model"

# To create more sophisticated Explores that involve multiple views, you can use the join parameter.
# Typically, join parameters require that you define the join type, join relationship, and a sql_on clause.
# Each joined view also needs to define a primary key.

explore: bharat_pe_data {}

explore: branch_master {}

explore: historic_inter_branch {}

explore: historic_purchase_data {}

explore: historic_sales_data {}

explore: historic_stock {}

explore: recommendation_audit_log {}

explore: retailware_data {}

explore: sample {}

explore: vw_utrtransaction_report {}

