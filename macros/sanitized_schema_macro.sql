{% macro generate_schema_name(custom_schema_name, node) -%}

    {%- if custom_schema_name == 'sanitized' -%}
        SANITIZED

    {%- elif custom_schema_name == 'conformed' -%}
        CONFORMED

    {%- elif custom_schema_name == 'curated' -%}
        CURATED
        
    {%- else -%}
        {{ target.schema }}
    {%- endif -%}

{%- endmacro %}

