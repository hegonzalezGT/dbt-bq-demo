SELECT
    o.order_id,
    c.customer_id,
    c.customer_name,
    p.product_id,
    p.product_name,
    o.quantity,
    o.order_date,
    {{get_date_parts('CURRENT_DATE()')}} as date_extract
FROM
    Raw.orders o
JOIN
    {{ ref("stg_customers")}} c on o.customer_id = c.customer_id
JOIN
    Raw.products2 p on o.product_id = p.product_id