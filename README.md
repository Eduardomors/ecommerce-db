# 🛒 E-Commerce Database

Modelagem de banco de dados relacional para um sistema de e-commerce, feito em PostgreSQL. Inclui schema completo, dados de exemplo, consultas avançadas e views para relatórios.

Projeto desenvolvido durante o 2º semestre de Ciência da Computação na FIAP para praticar modelagem relacional e SQL avançado.

## Modelo de Dados

```
clientes ──< enderecos
    │
    ├──< pedidos ──< itens_pedido >── produtos >── categorias
    │
    └──< avaliacoes >── produtos
```

### Tabelas

| Tabela | Descrição |
|--------|-----------|
| `clientes` | Cadastro dos clientes (nome, email, CPF) |
| `enderecos` | Endereços de entrega vinculados ao cliente |
| `categorias` | Categorias dos produtos |
| `produtos` | Catálogo com preço, estoque e categoria |
| `pedidos` | Pedidos com status e valor total |
| `itens_pedido` | Itens de cada pedido (N:N entre pedidos e produtos) |
| `avaliacoes` | Notas e comentários dos clientes sobre produtos |

## Estrutura dos Arquivos

```
├── schema.sql     # Criação das tabelas, constraints e índices
├── seed.sql       # Dados de exemplo para popular o banco
├── queries.sql    # 10 consultas de relatórios e análises
├── views.sql      # Views para dashboard e relatórios
└── README.md
```

## Como usar

### Com PostgreSQL instalado:

```bash
# cria o banco
createdb ecommerce

# executa os scripts na ordem
psql -d ecommerce -f schema.sql
psql -d ecommerce -f seed.sql
psql -d ecommerce -f views.sql

# testa as queries
psql -d ecommerce -f queries.sql
```

### Ou via psql interativo:

```sql
\i schema.sql
\i seed.sql
\i views.sql

-- testa uma view
SELECT * FROM vw_dashboard;
SELECT * FROM vw_resumo_produtos ORDER BY receita_gerada DESC;
```

## Consultas Implementadas

1. **Produtos mais vendidos** — ranking por quantidade e receita
2. **Faturamento mensal** — receita e ticket médio por mês
3. **Top clientes** — clientes que mais gastaram
4. **Avaliações** — média de notas e quantidade de reviews por produto
5. **Receita por categoria** — qual categoria vende mais
6. **Estoque baixo** — alerta de produtos com menos de 20 unidades
7. **Pedidos detalhados** — JOIN completo com cliente, endereço e itens
8. **Clientes inativos** — clientes que nunca fizeram pedido (LEFT JOIN)
9. **Acima da média** — subquery para achar produtos acima da média da categoria
10. **Taxa de conversão** — distribuição de pedidos por status

## Conceitos praticados

- Modelagem relacional e normalização
- Chaves primárias e estrangeiras
- Constraints (CHECK, UNIQUE, NOT NULL)
- Coluna gerada (GENERATED ALWAYS AS)
- Índices para otimização
- JOINs (INNER, LEFT)
- Funções de agregação (SUM, AVG, COUNT)
- GROUP BY / HAVING
- Subqueries correlacionadas
- STRING_AGG para concatenação
- CASE WHEN para lógica condicional
- Views para encapsular consultas complexas

## Tecnologia

- PostgreSQL 15+

---

Feito por [Eduardo Moreira](https://github.com/Eduardomors)
