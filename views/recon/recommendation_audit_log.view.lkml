# The name of this view in Looker is "Recommendation Audit Log"
view: recommendation_audit_log {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: recon.RecommendationAuditLog ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

  # Dates and timestamps can be represented in Looker using a dimension group of type: time.
  # Looker converts dates and timestamps to the specified timeframes within the dimension group.

  dimension_group: action_timestamp {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.ActionTimestamp ;;
  }
    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Action Type" in Explore.

  dimension: action_type {
    type: string
    sql: ${TABLE}.ActionType ;;
  }

  dimension: bharat_comments {
    type: string
    sql: ${TABLE}.BharatComments ;;
  }

  dimension: bharat_pay_id {
    type: number
    sql: ${TABLE}.BharatPayID ;;
  }

  dimension: log_id {
    type: number
    sql: ${TABLE}.LogID ;;
  }

  dimension: remark {
    type: string
    sql: ${TABLE}.Remark ;;
  }

  dimension: retailware_id {
    type: number
    sql: ${TABLE}.RetailwareID ;;
  }

  dimension: user_name {
    type: string
    sql: ${TABLE}.UserName ;;
  }
  measure: count {
    type: count
    drill_fields: [user_name]
  }
}
