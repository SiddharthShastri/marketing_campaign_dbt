{{ config(
    materialized='view'
) }}

with base as (
    select
        source_platform,
        campaign_name,
        campaign_date,
        sum(impressions) as total_impressions,
        sum(clicks) as total_clicks,
        sum(cost_usd) as total_spend,
        sum(conversions) as total_conversions
    from {{ ref('con_campaign_performance') }}
    group by source_platform, campaign_name, campaign_date
),

metrics as (
    select
        source_platform,
        campaign_name,
        campaign_date,
        total_impressions,
        total_clicks,
        total_conversions,
        total_spend,
        round(nullif(total_clicks, 0) / nullif(total_impressions, 0), 4) as ctr,
        round(nullif(total_conversions, 0) / nullif(total_clicks, 0), 4) as conversion_rate,
        round(nullif(total_conversions * 100, 0) / nullif(total_spend, 0), 2) as roi
    from base
)

select * from metrics
