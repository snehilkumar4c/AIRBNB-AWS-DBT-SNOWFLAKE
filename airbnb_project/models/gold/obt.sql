{%
    set config = [
        {
            'table_name': 'AIRBNB.SILVER.SILVER_BOOKINGS',
            'alias': 'silver_bookings',
            'columns': 'SILVER_BOOKINGS.*',
        },
        {
            'table_name': 'AIRBNB.SILVER.SILVER_LISTINGS',
            'alias': 'silver_listings',
            'columns': 'SILVER_LISTINGS.HOST_ID, SILVER_LISTINGS.PROPERTY_TYPE, SILVER_LISTINGS.ROOM_TYPE, SILVER_LISTINGS.ACCOMMODATES, SILVER_LISTINGS.BATHROOMS, SILVER_LISTINGS.BEDROOMS, SILVER_LISTINGS.PRICE_PER_NIGHT,SILVER_LISTINGS.PRICE_PER_NIGHT_TAG, SILVER_LISTINGS.CREATED_AT AS LISTING_CREATED_AT',  
            'join_condition': 'SILVER_BOOKINGS.LISTING_ID = SILVER_LISTINGS.LISTING_ID',
        },
        {
            'table_name': 'AIRBNB.SILVER.SILVER_HOSTS',
            'alias': 'silver_hosts',
            'columns': 'SILVER_HOSTS.HOST_NAME, SILVER_HOSTS.HOST_SINCE, SILVER_HOSTS.IS_SUPERHOST, SILVER_HOSTS.RESPONSE_RATE, SILVER_HOSTS.RESPONSE_RATE_TAG, SILVER_HOSTS.CREATED_AT AS HOST_CREATED_AT',  
            'join_condition': 'SILVER_LISTINGS.HOST_ID = SILVER_HOSTS.HOST_ID',
        }
    ]
%}

SELECT

{% for conf in config %} 
    {{ conf.columns }}{% if not loop.last %},{% endif %}
{% endfor %}

FROM 
    {% for conf in config%}
        {% if loop.first%}
            {{conf['table_name']}} AS {{conf['alias']}}
        {% else %}
            LEFT JOIN {{conf['table_name']}} AS {{conf['alias']}}
            ON {{conf['join_condition']}}
        {% endif %}
    {% endfor %}
