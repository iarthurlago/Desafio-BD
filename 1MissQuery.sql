-- Query 1 Incorreta


select
  billing_country as pais,
  count(invoice_id) as total_faturas
from
  invoice
group by
  pais,
  billing_city
having
  count(invoice_id) < 15
order by
  total_faturas desc;

--   Query 1 Correta

    select

    billing_country as pais,
    sum(total) as total_faturado,
    count(invoice_id) as total_faturas
    from
    invoice
    group by
    pais,
    billing_city
    having
    count(invoice_id) > 14
    order by
    total_faturas desc;

-- Having presente (count(invoice_id) < 15) o correto é count(invoice_id) > 15
-- Select - Não estava present o select para demonstra o total_faturado (sum(total) as total_faturado))
-- Código corrigido: Alterado somente o having que continha um menor quer 15 para um maior de 14


-- Query 2 Incorreta


select

  round(avg(total), 2) as ticket_medio
from
  invoice
where
  billing_country not like '%a'
group by
  pais
having
  round(avg(total), 2) > 5.00
order by
  ticket_medio desc;

--   Query 2 Correta

select
  billing_country as pais,
  round(avg(total), 2) as ticket_medio
from
  invoice
where
  billing_country not like '%a'
group by
  pais
having
  round(avg(total), 2) > 5.00
order by
  ticket_medio desc;
 
-- Faltava o Select correto, existia somente (round e avg) para fazer a média do ticket com 2 casas decimais
-- adicionado os paises que não estavam presente no select, sendo o (billing_country as pais)!!

### Query 3

> O time regional quer saber o faturamento total por estado no Brasil. Mostre o estado e o total faturado, apenas para estados onde o faturamento **passou de 30**. Ordene do estado que mais faturou para o que menos faturou.

```sql
select
  billing_state as estado,
  sum(total) as faturamento_total
from
  invoice
group by
  estado
having
  sum(total) > 30
order by
  estado asc;
```
troque asc por desc
tirei os null
troquei o order by estado por faturamento_total

```sql
select
  billing_state as estado,
  sum(total) as faturamento_total
from
  invoice
where
  billing_state is not null
group by
  estado
having
  sum(total) > 30
order by
  faturamento_total desc;
```
---

### Query 4

> O time de planejamento quer saber quantas faturas foram emitidas por mês em 2022. Mostre o mês e a contagem de faturas. Ordene do mês com mais faturas para o com menos.

```sql
select
  extract(month from invoice_date) as mes
from
  invoice
group by
  mes
having
  count(*) > 0
order by
  mes asc;
```

contar as faturas
where para os meses apenas de 2022
tirei o having
mes desc

```sql
select
  extract(month from invoice_date) as mes,
  count(*) as contagem_faturas
from
  invoice
where
  extract(year from invoice_date) = 2022
group by
  mes
order by
  contagem_faturas desc
---
```

q5-- errado

sql
select
  billing_city as cidade,
  sum(total) as faturamento_total      --falta o numero de faturas
from   
  invoice
group by
  cidade --falta a identificação da cidade
having
  count(total) > 3
order by
  faturamento_total desc;
 
--Oq há de errado: falta a cidade, numero de faturas


-- q5 certo

SELECT
    billing_city AS cidade,
    SUM(total) AS faturamento_total,
    COUNT(invoice_id) AS numero_de_faturas  --*mais de 3 faturas* <-- Isso já faz isso aqui
FROM
    invoice
WHERE  
    billing_country = 'USA' --Identificando o pais pq tava pegando de todos os paises 
GROUP BY
    cidade
HAVING
    COUNT(invoice_id) > 3
ORDER BY
    faturamento_total DESC; 

--q6 errado

select
  sum(total) as faturamento_total --falta algum dos faturamentos
from
  invoice
group by
  extract(year from invoice_date)
order by
  extract(year from invoice_date) asc;

--oq há de errado: falta apenas puxar o ano! Extract ano... 

  --q6 certo

select
  sum(total) as faturamento_total,  extract(year from invoice_date)
from
  invoice
group by
  extract(year from invoice_date)
order by
  extract(year from invoice_date) asc;

/*Q7 
Estava mostrando apenas o valor da fatura,teve que mudar para mostrar o invoice_id */ 

select
  invoice_id,
  total as valor_fatura
from
  invoice
where
  total > 15
order by
  total desc;

-- Q8 (Nao foi alterado) 

  select
  billing_city as cidade,
  count(invoice_id) as total_faturas
from
  invoice
group by
  cidade
having
  count(invoice_id) >= 2
order by
  total_faturas desc;

--#9
--Query Incorreta
```sql
select
  city as cidade
from
  employee
order by
  cidade asc;
```
--Essa query não resolve o enunciado porque: primeiramente não tem um count para contar os funcionarios, segundamente porque não tem nem um agrupamento, poruqe estã em ordem crescente, porque não tem uma soma de funcionarios para mostrar o total deles.

--How I do and Query Correta

select
  city as cidade, count(phone) as funcionarios
from
  employee
group by 
  city
order by
  funcionarios desc;

--#10
--Query Errada
select
  count(employee_id) as total_funcionarios
from
  employee
group by
  title
having
  count(employee_id) > 1
order by
  total_funcionarios desc;

--Essa query esta errada pois nao seleciona o campo titulo para ordenalo, porque tem um having totalmente desnecessario.

--How I do and Query Correta
select
 title, count(employee_id) as total_funcionarios
from
  employee
group by
  title
order by
  total_funcionarios desc;