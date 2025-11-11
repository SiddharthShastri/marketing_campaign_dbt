with source as (
    select * from {{ ref('stg_google_ads') }}
)
--working
select
    campaign_id,
    campaign_name,
    ad_group_name,
    impressions,
    clicks,
    cost_usd,
    conversions,
    campaign_date,
    round((clicks / nullif(impressions, 0)) * 100, 2) as ctr,
    round((conversions / nullif(clicks, 0)) * 100, 2) as conversion_rate
from source
where campaign_name not ilike '%test%'

