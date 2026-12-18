# MINI MUNDO – COOPERATIVA DE CANA-DE-AÇÚCAR

## 1. Descrição do Negócio

A Cooperativa de Cana-de-Açúcar é formada por produtores rurais associados que cultivam e comercializam cana-de-açúcar. Sua finalidade é oferecer assistência técnica, comercializar insumos agrícolas e representar os produtores junto às usinas parceiras.

Cada produtor possui um cadastro com seus dados pessoais e um código único de identificação.

Os produtores realizam entregas de cana-de-açúcar nas usinas conveniadas. Para cada entrega, são registrados o produtor, a usina, a data, a quantidade de toneladas e o valor recebido pela produção.

A cooperativa cobra uma contribuição anual dos associados, calculada com base em um percentual sobre o valor recebido pela venda da cana durante o ano de referência. Com autorização do produtor, a usina desconta esse valor do pagamento da produção e realiza o repasse à cooperativa, que registra o recebimento da contribuição.

A cooperativa também comercializa insumos agrícolas, como fertilizantes, adubos, herbicidas, inseticidas e sementes. Os produtores podem realizar várias compras ao longo do ano. Cada compra pode conter diferentes insumos, sendo registrados a quantidade e o valor unitário de cada item no momento da venda.

Além disso, a cooperativa oferece assistência técnica por meio de agrônomos, que realizam visitas às propriedades rurais. Cada visita registra a data, as observações e as recomendações técnicas feitas ao produtor.

O sistema deve permitir o gerenciamento dos produtores, das usinas, das entregas de cana, das contribuições anuais, dos insumos, das compras e das visitas técnicas.

## 2. Regras de Negócio

1. Todo produtor cadastrado deve ser associado à cooperativa.
2. Cada produtor possui um código único de identificação.
3. Um produtor pode realizar várias entregas de cana.
4. Cada entrega pertence a um único produtor.
5. Uma usina pode receber entregas de vários produtores.
6. Cada entrega é destinada a uma única usina.
7. A contribuição anual é calculada com base em um percentual sobre o valor recebido pelo produtor pela venda da cana.
8. O desconto da contribuição depende da autorização do produtor.
9. A usina é responsável por repassar à cooperativa o valor descontado.
10. Cada contribuição anual pertence a um único produtor e possui um ano de referência.
11. Um produtor pode realizar várias compras de insumos.
12. Cada compra pertence a um único produtor.
13. Uma compra pode conter vários insumos.
14. Um insumo pode participar de várias compras.
15. Cada item da compra registra a quantidade e o valor unitário do insumo.
16. O valor total da compra corresponde à soma dos valores de seus itens.
17. A cooperativa possui agrônomos responsáveis pela assistência técnica.
18. Um agrônomo pode realizar várias visitas técnicas.
19. Cada visita técnica é realizada por um único agrônomo.
20. Um produtor pode receber várias visitas técnicas.
21. Cada visita técnica está associada a um único produtor.
22. Cada visita técnica deve registrar a data, as observações e as recomendações realizadas.

## 3. Arquivos do Projeto

O projeto contém os seguintes arquivos:

- `script-ddl.sql`: criação do banco de dados, das tabelas e alterações na estrutura.
- `script-dml.sql`: inserção, atualização e exclusão de dados.
- `script-dql.sql`: consultas e relatórios para análise das informações.
- `DER_Cooperativa_Atualizado.png`: diagrama entidade-relacionamento atualizado.
- `ENTIDADES_E_ATRIBUTOS.md`: documentação das entidades e seus atributos.
- `Cardinalidade`: documentação dos relacionamentos e suas cardinalidades.

## 4. Tecnologia Utilizada

- Banco de dados: MariaDB.
- Linguagem de consulta: SQL.
- Ferramenta de gerenciamento: MySQL Workbench.
- Controle de versão e armazenamento do projeto: Git e GitHub.

## 5. Diagrama Entidade-Relacionamento (DER)

O diagrama abaixo apresenta a estrutura atualizada do banco de dados da Cooperativa de Cana-de-Açúcar, com suas entidades, atributos e relacionamentos.

![Diagrama Entidade-Relacionamento da Cooperativa](DER_Cooperativa_Atualizado.png)
