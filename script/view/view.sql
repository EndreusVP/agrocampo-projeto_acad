CREATE VIEW vw_producao_safras AS
SELECT s.id_safra,
       s.ano_ref,
       c.nome AS cultura,
       r.nome AS propriedade,
       r.municipio,
       r.estado,
       p.nome_comp AS produtor,
       s.data_inicio,
       s.data_fim AS data_termino_prevista,
       pr.area_cultivada_ha,
       pr.quantidade_produzida_t,
       ROUND(pr.quantidade_produzida_t / pr.area_cultivada_ha, 2) AS produtividade_t_ha,
       pr.data_colheita,
       CASE WHEN pr.id_producao IS NULL THEN 'Sem colheita'
            ELSE 'Colhida' END AS situacao
FROM safra s
JOIN cultura_agricola c ON c.id_cult = s.id_cult
JOIN propriedades_rurais r ON r.id_pro_rurais = s.id_pro_rurais
JOIN produtor_rural p ON p.id_produtor = r.id_produtor
LEFT JOIN producao pr ON pr.id_safra = s.id_safra;