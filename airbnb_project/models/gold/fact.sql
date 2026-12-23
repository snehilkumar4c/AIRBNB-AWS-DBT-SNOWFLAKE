{%
    set config = [
        {
            'table_name': 'AIRBNB.GOLD.OBT',
            'alias': 'GOLD_obt',
            'columns': 'GOLD_obt.BOOKING_ID, GOLD_obt.BOOKING_DATE, GOLD_obt.HOST_ID, GOLD_obt.ACCOMMODATES, GOLD_obt.BATHROOMS, GOLD_obt.BEDROOMS, GOLD_obt.PRICE_PER_NIGHT,GOLD_obt.RESPONSE_RATE',
        },
        {
            'table_name': 'AIRBNB.GOLD.DIM_LISTINGS',
            'alias': 'DIM_listings',
            'columns': '',  
            'join_condition': 'DIM_listings.LISTING_ID = GOLD_obt.LISTING_ID',
        },
        {
            'table_name': 'AIRBNB.GOLD.DIM_HOSTS',
            'alias': 'DIM_hosts',
            'columns': '',  
            'join_condition': 'DIM_hosts.HOST_ID = GOLD_obt.HOST_ID',
        }
    ]
%}

SELECT

  {{ config[0]['columns'] }}


FROM 
    {% for conf in config%}
        {% if loop.first%}
            {{conf['table_name']}} AS {{conf['alias']}}
        {% else %}
            LEFT JOIN {{conf['table_name']}} AS {{conf['alias']}}
            ON {{conf['join_condition']}}
        {% endif %}
    {% endfor %}
