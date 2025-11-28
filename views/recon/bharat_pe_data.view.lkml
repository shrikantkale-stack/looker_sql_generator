# The name of this view in Looker is "Bharat Pe Data"
view: bharat_pe_data {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: recon.BharatPeData ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Amount" in Explore.

  dimension: amount {
    type: number
    sql: ${TABLE}.Amount ;;
  }

  dimension: bharat_pay_id {
    type: number
    sql: ${TABLE}.BharatPayID ;;
  }

  dimension: bill_prefix {
    type: number
    sql: ${TABLE}.BillPrefix ;;
  }

  dimension: comments {
    type: string
    sql: ${TABLE}.Comments ;;
  }
  # Dates and timestamps can be represented in Looker using a dimension group of type: time.
  # Looker converts dates and timestamps to the specified timeframes within the dimension group.

  dimension_group: created {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.CreatedAt ;;
  }

  dimension_group: date {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.DateTime ;;
  }

  dimension: mapped_branch_code {
    type: number
    sql: ${TABLE}.MappedBranchCode ;;
  }

  dimension: mode {
    type: string
    sql: ${TABLE}.Mode ;;
  }

  dimension: order_id {
    type: string
    sql: ${TABLE}.OrderID ;;
  }

  dimension: received_from {
    type: string
    sql: ${TABLE}.ReceivedFrom ;;
  }

  dimension: store_base {
    type: string
    sql: ${TABLE}.StoreBase ;;
  }

  dimension: store_name {
    type: string
    sql: ${TABLE}.StoreName ;;
  }

  dimension: store_name_clean {
    type: string
    sql: ${TABLE}.StoreNameClean ;;
  }

  dimension: store_num {
    type: number
    sql: ${TABLE}.StoreNum ;;
  }

  dimension: terminal_name {
    type: string
    sql: ${TABLE}.TerminalName ;;
  }

  dimension_group: updated {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.UpdatedAt ;;
  }

  dimension: utrid {
    type: string
    sql: ${TABLE}.UTRID ;;
  }

  dimension: vpa {
    type: string
    sql: ${TABLE}.VPA ;;
  }
  measure: count {
    type: count
    drill_fields: [store_name, terminal_name]
  }
}
