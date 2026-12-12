-- Una devolución debe tener monto neto 0 y no puede ser anterior a la compra
select purchase_id, purchased_at, returned_at, net_amount
from {{ ref('int_purchases_enriched') }}
where is_returned
  and (net_amount <> 0 or returned_at < purchased_at)
