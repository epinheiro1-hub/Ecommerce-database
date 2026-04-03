use ecommerce;

-- Consultas básicas
select * from clients;
select idClients,clientName,email,clientType from clients order by clientName;

-- Quantos pedidos foram feitos por cada cliente
select
    c.idClients,
    c.clientName as cliente,
    c.clientType as tipo,
    COUNT(o.idOrder) as total_pedidos,
    SUM(o.sendValue) as valor_frete_total,          
    MAX(o.orderDescription) as ultimo_pedido_descricao
from clients c
left join orders o on c.idClients = o.idOrderClient
group by c.idClients, c.clientName, c.clientType
order by total_pedidos DESC, valor_frete_total DESC;

-- Algum vendedor também é fornecedor
select 
    s.SocialName as seller_name,
    s.CNPJ,
    sup.SocialName as supplier_name
from seller s
inner join supplier sup on s.CNPJ = sup.CNPJ
order by s.SocialName; 

-- Relação de produtos, fornecedor e nome de produto
select 
    p.Pname as produto,
    sup.SocialName as fornecedor,
    ps.quantity as quantidade_fornecida,
    st.quantity as quantidade_em_estoque,
    st.storageLocation as local_estoque
from product p
left join productSupplier ps on p.idProdutct = ps.idPsProduct
left join supplier sup on ps.idPsSupplier = sup.idSupplier
left join storageLocation sl on p.idProdutct = sl.idLproduct
left join productStorage st on sl.idLstorage = st.idProdStorage
order by sup.SocialName, p.Pname;
