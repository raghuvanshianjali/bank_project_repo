load data
infile 'data.txt'
into table CR103_CREDIT_REPORTS
append
fields terminated by ":"
(report_name,frequency,report_group,format,retention_period)
