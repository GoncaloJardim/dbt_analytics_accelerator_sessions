-- Business Request: the Marketing team wants one table where each row is a customer
-- Step 1: from one row per ORDER to one row per CUSTOMER
with customers as (
    select
        user_id as customer_id,
        min(date(purchase_ts)) as first_order_date,
        max(date(purchase_ts)) as last_order_date,
        count(order_id) as lifetime_orders,
        sum(usd_price) as lifetime_revenue_usd
    from {{ ref('int_orders_regions') }}
    group by user_id
)

-- Step 2: add business labels
select
    *,
    round(lifetime_revenue_usd / lifetime_orders, 2) as avg_order_value_usd,
    date_diff('2021-12-31', last_order_date, day) as days_since_last_order,

    case
        when lifetime_orders = 1 then 'one-time'
        when lifetime_orders <= 3 then 'repeat'
        else 'loyal'
    end as customer_type,

    case
        when lifetime_revenue_usd >= 1000 then 'VIP'
        when lifetime_revenue_usd >= 300 then 'high'
        else 'standard'
    end as value_tier,

    case
        when date_diff('2021-12-31', last_order_date, day) <= 90 then 'active'
        when date_diff('2021-12-31', last_order_date, day) <= 365 then 'at risk'
        else 'churned'
    end as status

from customers


