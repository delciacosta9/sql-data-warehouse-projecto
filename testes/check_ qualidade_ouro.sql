/*
===============================================================================
Verificações de Qualidade
===============================================================================
Objetivo do Script:
    Este script realiza verificações de qualidade para validar a integridade,
    consistência e precisão da Camada Ouro. Estas verificações garantem:
    - Unicidade das chaves substitutas nas tabelas de dimensão.
    - Integridade referencial entre as tabelas de factos e dimensões.
    - Validação dos relacionamentos no modelo de dados para fins analíticos.

Notas de Utilização:
    - Investigue e resolva quaisquer discrepâncias encontradas durante as verificações.
===============================================================================
*/

-- ====================================================================
-- Verificando 'ouro.dim_customers'
-- ====================================================================
-- Verificar a Unicidade da Chave do Cliente em ouro.dim_customers
-- Expectativa: Nenhum resultado
SELECT
    customer_key,
    COUNT(*) AS duplicate_count
FROM ouro.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1;

-- ====================================================================
-- Verificando 'ouro.dim_products'
-- ====================================================================
-- Verificar a Unicidade da Chave do Produto em ouro.dim_products
-- Expectativa: Nenhum resultado
SELECT
    product_key,
    COUNT(*) AS duplicate_count
FROM ouro.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1;

-- ====================================================================
-- Verificando 'ouro.fact_sales'
-- ====================================================================
-- Verificar a conectividade do modelo de dados entre a tabela de factos e as dimensões
SELECT *
FROM ouro.fact_sales f
LEFT JOIN ouro.dim_customers c
ON c.customer_key = f.customer_key
LEFT JOIN ouro.dim_products p
ON p.product_key = f.product_key
WHERE p.product_key IS NULL OR c.customer_key IS NULL
