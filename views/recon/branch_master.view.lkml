# The name of this view in Looker is "Branch Master"
view: branch_master {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: recon.BranchMaster ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Branch Code" in Explore.

  dimension: branch_code {
    type: number
    sql: ${TABLE}.BranchCode ;;
  }

  dimension: branch_name {
    type: string
    sql: ${TABLE}.BranchName ;;
  }
  measure: count {
    type: count
    drill_fields: [branch_name]
  }
}
