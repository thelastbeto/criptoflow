-- Freshness do gold: o teste FALHA quando esta consulta devolve uma linha.
--
-- Lê o fct_precos que o dbt acabou de gravar no lake, ou seja, o mesmo
-- Parquet que o consultar.py serve. Falha se o dado mais novo tiver mais de
-- `gold_max_horas` horas (dbt_project.yml), ou se o fct_precos estiver vazio.
--
-- Fuso: o stg_mercado converte o coletado_em com cast(... as timestamp), que
-- usa o fuso da sessão. O "agora" passa pelo MESMO cast, na mesma sessão,
-- então a comparação vale em qualquer fuso (Airflow em UTC ou WSL local).
select
    max(coletado_em)                        as mais_recente,
    timezone('UTC', current_timestamp)      as agora_utc
from {{ ref('fct_precos') }}
having max(coletado_em) is null
    or max(coletado_em) < timezone('UTC', current_timestamp)
                          - interval '{{ var("gold_max_horas") }} hours'