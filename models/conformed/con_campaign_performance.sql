{{ config(
    materialized='table'
) }}

with meta as (
    select
        'Meta Ads' as source_platform,
        campaign_id,
        campaign_name,
        impressions,
        clicks,
        spend_usd as cost_usd,
        conversions,
        campaign_date
    from {{ ref('san_meta_ads') }}
),
google as (
    select
        'Google Ads' as source_platform,
        campaign_id,
        campaign_name,
        impressions,
        clicks,
        cost_usd,
        conversions,
        campaign_date
    from {{ ref('san_google_ads') }}
),
email as (
    select
        'Email Campaigns' as source_platform,
        campaign_id,
        subject_line as campaign_name,
        sent_count as impressions,
        click_count as clicks,
        null as cost_usd,
        open_count as conversions,
        campaign_date
    from {{ ref('san_email_campaigns') }}
)

select * from meta
union all
select * from google
union all
select * from email
--working