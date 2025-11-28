# The name of this view in Looker is "Vw Utrtransaction Report"
view: vw_utrtransaction_report {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: recon.vw_UTRTransactionReport ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Audit Action" in Explore.

  dimension: audit_action {
    type: string
    sql: ${TABLE}.AuditAction ;;
  }

  dimension: audit_remark {
    type: string
    sql: ${TABLE}.AuditRemark ;;
  }
  # Dates and timestamps can be represented in Looker using a dimension group of type: time.
  # Looker converts dates and timestamps to the specified timeframes within the dimension group.

  dimension_group: audit_timestamp {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.AuditTimestamp ;;
  }

  dimension: audit_user {
    type: string
    sql: ${TABLE}.AuditUser ;;
  }

  dimension: bharat_amount {
    type: number
    sql: ${TABLE}.BharatAmount ;;
  }

  dimension_group: bharat {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.BharatDate ;;
  }

  dimension: bharat_pay_id {
    type: number
    sql: ${TABLE}.BharatPayID ;;
  }

  dimension: bharat_utr {
    type: string
    sql: ${TABLE}.BharatUTR ;;
  }

  dimension: bharat_vpa {
    type: string
    sql: ${TABLE}.BharatVPA ;;
  }

  dimension: bill_no {
    type: string
    sql: ${TABLE}.BillNo ;;
  }

  dimension: combined_retail_count {
    type: number
    sql: ${TABLE}.CombinedRetailCount ;;
  }

  dimension: diff_amount {
    type: number
    sql: ${TABLE}.DiffAmount ;;
  }

  dimension: diff_flag {
    type: string
    sql: ${TABLE}.DiffFlag ;;
  }

  dimension: id {
    type: number
    sql: ${TABLE}.ID ;;
  }

  dimension: mapped_branch_code {
    type: number
    sql: ${TABLE}.MappedBranchCode ;;
  }

  dimension: match_status {
    type: string
    sql: ${TABLE}.MatchStatus ;;
  }

  dimension: remark {
    type: string
    sql: ${TABLE}.Remark ;;
  }

  dimension: retail_bharatpe_amount {
    type: number
    sql: ${TABLE}.RetailBharatpeAmount ;;
  }

  dimension: retail_branch_code {
    type: number
    sql: ${TABLE}.RetailBranchCode ;;
  }

  dimension: retail_branch_name {
    type: string
    sql: ${TABLE}.RetailBranchName ;;
  }

  dimension: retail_comment {
    type: string
    sql: ${TABLE}.RetailComment ;;
  }

  dimension_group: retail {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.RetailDate ;;
  }

  dimension: retail_instr_no {
    type: string
    sql: ${TABLE}.RetailInstrNo ;;
  }

  dimension: retail_net_amount {
    type: number
    sql: ${TABLE}.RetailNetAmount ;;
  }

  dimension: retailware_id {
    type: number
    sql: ${TABLE}.RetailwareID ;;
  }

  dimension: store_name {
    type: string
    sql: ${TABLE}.StoreName ;;
  }
  measure: count {
    type: count
    drill_fields: [retail_branch_name, store_name]
  }
}
