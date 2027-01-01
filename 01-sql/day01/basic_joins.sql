-- Left join + IS NULL = anti-join pattern to find unmatched rows
select v.customer_id,count(v.visit_id) as count_no_trans
from visits v left join transactions t
on v.visit_id=t.visit_id
where t.transaction_id is null
group by v.customer_id;



select w1.id from weather w1,weather w2 where DATEDIFF(w1.recordDate,w2.recordDate)=1 and w1.temperature>w2.temperature
