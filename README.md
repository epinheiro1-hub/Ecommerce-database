## Sobre o Projeto

Este projeto foi desenvolvido como **desafio do projeto** do módulo 'Explorando Bancos Relacionais e Consultas SQL'
O objetivo é **replicar a modelagem completa de um banco de dados relacional** para um cenário real de **e-commerce**.

O modelo contempla as principais entidades de um comércio eletrônico, incluindo:
- Cadastro de clientes PF e PJ na mesma tabela
- Controle de pedidos, pagamentos e entregas
- Relacionamento entre produtos, fornecedores e vendedores
- Estoque e localização de produtos



## Objetivo do Desafio

Replicar uma modelagem de banco de dados funcional para um e-commerce.


## Tecnologias Utilizadas

- **MySQL Workbench**

## Estrutura do Banco de Dados

### Tabelas Criadas:

| Tabela                | Descrição                                      |
|-----------------------|------------------------------------------------|
| `clients`             | Clientes PF e PJ                               |
| `payment`             | Formas de pagamento do cliente                 |
| `product`             | Produtos do catálogo                           |
| `orders`              | Pedidos realizados pelos clientes              |
| `delivery`            | Entregas com status e código de rastreio       |
| `supplier`            | Fornecedores                                   |
| `seller`              | Vendedores                                     |
| `productSeller`       | Relação N:M entre produtos e vendedores        |
| `productSupplier`     | Relação N:M entre produtos e fornecedores      |
| `productOrder`        | Itens de cada pedido                           |
| `productStorage`      | Estoque físico                                 |
| `storageLocation`     | Localização do estoque                         |



## Como Executar o Projeto

1. Abra o **MySQL Workbench**
2. Crie um novo schema chamado `ecommerce`
3. Execute o arquivo `ecommerce.sql`
4. Execute o arquivo `consultas_ecommerce.sql` para testar as queries


## Consultas

- 1.Quantos pedidos foram feitos por cada cliente
- 2.Vendedores que também são fornecedores
- 3.Relação completa de produtos × fornecedores × estoque
- 4.Relatório de pedidos com pagamento e status de entrega

## Cláusulas executadas

- 1.Recuperações simples com SELECT Statement
- 2.Filtros com WHERE Statement
- 3.ORDER BY
- 4.GROUP BY
- 5.HAVING Statement
- 6.Junções entre tabelas para fornecer uma perspectiva mais complexa dos dados
