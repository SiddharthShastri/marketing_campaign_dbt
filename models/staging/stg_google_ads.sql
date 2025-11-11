with source as (
    select * from {{ source('raw', 'google_ads') }}
),

renamed as (
    select
        campaign_id,
        campaign_name,
        ad_group_name,
        impressions,
        clicks,
        cost_usd,
        conversions,
        date as campaign_date
    from source
)
--working
select * from renamed



