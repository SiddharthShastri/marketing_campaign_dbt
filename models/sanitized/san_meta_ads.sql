with source as (
    select * from {{ ref('stg_meta_ads') }}
)

select
    campaign_id,
    campaign_name,
    ad_set_name,
    impressions,
    clicks,
    spend_usd,
    conversions,
    campaign_date,
    round((clicks / nullif(impressions, 0)) * 100, 2) as ctr
from source
where campaign_name not ilike '%test%'

--working

