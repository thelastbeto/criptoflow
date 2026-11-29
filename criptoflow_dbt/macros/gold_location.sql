{#
  Onde cada mart do gold é gravado no lake (materialização external).
  - Airflow (produção): DBT_GOLD_PREFIX=gold
      -> s3://criptoflow/gold/<nome>/<nome>.parquet  (as chaves que o consultar.py lê)
  - Local (padrão, sem a variável): dev/gold
      -> s3://criptoflow/dev/gold/<nome>/<nome>.parquet  (teste não sobrescreve o servido)
#}
{% macro gold_location(nome) -%}
s3://criptoflow/{{ env_var('DBT_GOLD_PREFIX', 'dev/gold') }}/{{ nome }}/{{ nome }}.parquet
{%- endmacro %}
