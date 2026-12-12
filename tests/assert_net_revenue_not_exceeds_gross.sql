select
    sale_date,
    net_revenue
from {{ ref('fct_sales_summary') }}
where net_revenue < 0
