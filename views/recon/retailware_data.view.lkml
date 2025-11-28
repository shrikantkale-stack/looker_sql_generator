# The name of this view in Looker is "Retailware Data"
view: retailware_data {
  # The sql_table_name parameter indicates the underlying database table
  # to be used for all fields in this view.
  sql_table_name: recon.RetailwareData ;;

  # No primary key is defined for this view. In order to join this view in an Explore,
  # define primary_key: yes on a dimension that has no repeated values.

    # Here's what a typical dimension looks like in LookML.
    # A dimension is a groupable field that can be used to filter query results.
    # This dimension will be called "Bharatpe Pamt" in Explore.

  dimension: bharatpe_pamt {
    type: number
    sql: ${TABLE}.BharatpePAmt ;;
  }

  dimension: bill_no {
    type: string
    sql: ${TABLE}.BillNo ;;
  }

  dimension: branch_code {
    type: number
    sql: ${TABLE}.BranchCode ;;
  }
  # Dates and timestamps can be represented in Looker using a dimension group of type: time.
  # Looker converts dates and timestamps to the specified timeframes within the dimension group.

  dimension_group: chq_status {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.ChqStatusDate ;;
  }

  dimension: comments {
    type: string
    sql: ${TABLE}.Comments ;;
  }

  dimension_group: created {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.CreatedAt ;;
  }

  dimension: cust_phno {
    type: string
    sql: ${TABLE}.CustPhno ;;
  }

  dimension: customer {
    type: string
    sql: ${TABLE}.Customer ;;
  }

  dimension_group: date {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.Date ;;
  }

  dimension: instr_no {
    type: string
    sql: ${TABLE}.InstrNo ;;
  }

  dimension_group: instru_date {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.InstruDate ;;
  }

  dimension_group: instru_time {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.InstruTime ;;
  }

  dimension: narration {
    type: string
    sql: ${TABLE}.Narration ;;
  }

  dimension: net_amount {
    type: number
    sql: ${TABLE}.NetAmount ;;
  }

  dimension: retailware_id {
    type: number
    sql: ${TABLE}.RetailwareID ;;
  }

  dimension_group: time {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.Time ;;
  }

  dimension_group: updated {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.UpdatedAt ;;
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
