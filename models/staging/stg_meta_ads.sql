with source as (
    select * from {{ source('raw', 'meta_ads') }}
),
--working
renamed as (
    select
        campaign_id,
        campaign_name,
        ad_set_name,
        impressions,
        clicks,
        spend_usd,
        conversions,
        date as campaign_date
    from source
)

select * from renamed



