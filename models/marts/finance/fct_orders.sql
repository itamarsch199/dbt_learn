SELECT 
o.order_id,
o.customer_id,
sum(case when p.status = 'success' then p.amount end) as total_amount
FROM {{ ref('stg_jaffle_shop__orders') }} AS o
LEFT JOIN {{ ref('stg_stripe__payments') }} AS p
    ON o.order_id=p.order_id
group by
    o.order_id,
    o.customer_id
