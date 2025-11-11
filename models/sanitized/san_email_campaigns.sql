with source as (
    select * from {{ ref('stg_email_campaigns') }}
)

select
    campaign_id,
    subject_line,
    sent_count,
    open_count,
    click_count,
    unsubscribes,
    campaign_date,
    round((open_count / nullif(sent_count, 0)) * 100, 2) as open_rate,
    round((click_count / nullif(open_count, 0)) * 100, 2) as click_through_rate
from source
where subject_line not ilike '%test%'




--working

