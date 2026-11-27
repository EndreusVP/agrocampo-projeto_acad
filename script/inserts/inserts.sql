INSERT INTO produtor_rural (nome_comp, cpf, telefone) VALUES
    ('Carlos Henrique Almeida',  '12345678901', '(64)99911-2233'),
    ('Marina Souza Ribeiro',     '98765432100', '(62)98877-4455'),
    ('João Batista Ferreira',    '23456789012', '(66)99655-1020'),
    ('Ana Paula Martins',        '34567890123', '(34)99788-3041'),
    ('Roberto Carlos Nunes',     '45678901234', '(67)99812-7765'),
    ('Luciana Pereira Lima',     '56789012345', '(44)99934-5521'),
    ('Antônio Marcos Teixeira',  '67890123456', '(65)99601-8890'),
    ('Fernanda Costa Oliveira',  '78901234567', '(16)99722-6403'),
    ('Paulo Sérgio Duarte',      '89012345678', '(54)99543-1187'),
    ('Cláudia Regina Barbosa',   '90123456789', '(35)99870-2256');

INSERT INTO propriedades_rurais (nome, municipio, estado, area_total, id_produtor) VALUES
    ('Fazenda Boa Esperança',  'Rio Verde',               'GO',  850.00,  1),
    ('Sítio Água Limpa',       'Jataí',                   'GO',  320.50,  1),
    ('Fazenda Santa Clara',    'Patrocínio',              'MG',  410.75,  2),
    ('Fazenda Três Irmãos',    'Sorriso',                 'MT', 1250.00,  3),
    ('Fazenda Horizonte',      'Uberaba',                 'MG',  980.40,  4),
    ('Fazenda Pantanal Verde', 'Dourados',                'MS', 1100.00,  5),
    ('Fazenda Ouro Branco',    'Cascavel',                'PR',  560.30,  6),
    ('Fazenda Cerrado Vivo',   'Rondonópolis',            'MT', 1480.00,  7),
    ('Fazenda Canavial',       'Ribeirão Preto',          'SP',  720.90,  8),
    ('Fazenda Pinhal',         'Passo Fundo',             'RS',  430.00,  9),
    ('Sítio Boa Vista',        'Varginha',                'MG',  150.25, 10),
    ('Fazenda Bela Vista',     'Luís Eduardo Magalhães',  'BA', 1320.00,  3);

INSERT INTO cultura_agricola (nome, descricao, temp_cult_dias) VALUES
    ('Soja',            'Grão oleaginoso de ciclo anual, base de farelo e óleo',  120),
    ('Milho',           'Cereal para ração, consumo humano e etanol',             140),
    ('Café',            'Cultura perene de alto valor comercial',                 365),
    ('Algodão',         'Produz pluma para a indústria têxtil e caroço',          180),
    ('Cana-de-açúcar',  'Matéria-prima de açúcar e etanol, ciclo longo',          420),
    ('Feijão',          'Leguminosa básica da alimentação brasileira',             90),
    ('Trigo',           'Cereal de inverno para farinhas e panificação',          120),
    ('Arroz',           'Cereal cultivado em áreas irrigadas ou de sequeiro',     130),
    ('Sorgo',           'Cereal resistente à seca, usado em ração animal',        110),
    ('Girassol',        'Oleaginosa para óleo comestível e biodiesel',            100);

INSERT INTO safra (ano_ref, data_inicio, data_fim, id_pro_rurais, id_cult) VALUES
    (2025, '2025-09-15', '2026-01-20',  1, 1),
    (2025, '2025-09-20', '2026-02-10',  2, 2),
    (2025, '2025-03-01', '2026-03-01',  3, 3),
    (2025, '2025-10-05', '2026-02-15',  4, 1),
    (2025, '2025-11-20', '2026-06-10',  5, 4),
    (2025, '2025-09-25', '2026-01-30',  6, 1),
    (2025, '2025-05-10', '2025-09-10',  7, 7),
    (2025, '2025-02-15', '2025-07-10',  8, 2),
    (2025, '2025-04-01', '2026-06-30',  9, 5),
    (2025, '2025-10-01', '2026-03-15', 10, 8),
    (2026, '2026-02-10', '2026-06-10', 12, 9),
    (2026, '2026-09-10', '2027-01-25',  1, 1);

INSERT INTO producao (area_cultivada_ha, quantidade_produzida_t, data_colheita, id_safra) VALUES
    ( 800.00,  2880.00, '2026-01-18',  1),
    ( 300.00,  2100.00, '2026-02-08',  2),
    ( 400.00,   720.00, '2025-07-20',  3),
    (1200.00,  4440.00, '2026-02-12',  4),
    ( 950.00,  4275.00, '2026-06-08',  5),
    (1050.00,  3780.00, '2026-01-28',  6),
    ( 540.00,  1890.00, '2025-09-08',  7),
    (1400.00,  9800.00, '2025-07-05',  8),
    ( 700.00, 56000.00, '2026-06-25',  9),
    ( 410.00,  3280.00, '2026-03-12', 10),
    (1000.00,  3500.00, '2026-06-05', 11);