SELECT 
    id as payment_id,
    ORDERID as order_id,
    AMOUNT as amount,
    STATUS

FROM raw.stripe.payment


