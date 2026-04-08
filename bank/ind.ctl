load data
infile 'ind.txt'
into table CR_INDEX
append
fields terminated by ","
(account_name,address,tareek,account_no,ifs_code,credit_no,balance)
