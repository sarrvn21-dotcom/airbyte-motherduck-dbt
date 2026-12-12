-- El monto neto nunca puede superar al bruto
select purchase_id, gross_amount, net_amount
from {{ ref('fct_purchases') }}
where net_amount > gross_amount
