with source as (
    select * from {{ source('raw', 'email_campaigns') }}
),

renamed as (
    select
        campaign_id,
        subject_line,
        sent_count,
        open_count,
        click_count,
        unsubscribes,
        send_date as campaign_date
    from source
)

select * from renamed
--working

