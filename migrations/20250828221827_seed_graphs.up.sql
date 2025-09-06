INSERT INTO graph_graphs (id, owner_id, name)
VALUES ('62a440ef-0342-4e98-83d5-cfb6eee59625',
        '50eb424d-b0e4-4042-8c41-763c3684e853',
        'graph 1 test graph'),

       ('e31120be-a063-43d4-9fca-9ba13acffe8f',
        '50eb424d-b0e4-4042-8c41-763c3684e853',
        'graph 2 test graph');


INSERT INTO graph_nodes (id, graph_id, name)
VALUES ('1fbcb7e3-4be6-40c1-98af-be5ed2c4a235',
        '62a440ef-0342-4e98-83d5-cfb6eee59625',
        'graph 1 - node 1'),

       ('ad41f6dd-5018-4660-8814-1825f2465a31',
        '62a440ef-0342-4e98-83d5-cfb6eee59625',
        'graph 1 - node 2'),

       ('713bc898-d4ec-4d45-836e-98f8e646d5f3',
        '62a440ef-0342-4e98-83d5-cfb6eee59625',
        'graph 1 - node 3'),

       ('9188f653-34ca-4d3c-8d16-c015104892a0',
        '62a440ef-0342-4e98-83d5-cfb6eee59625',
        'graph 1 - node 4');


INSERT INTO graph_links (from_node_id, to_node_id)
VALUES ('1fbcb7e3-4be6-40c1-98af-be5ed2c4a235', 'ad41f6dd-5018-4660-8814-1825f2465a31'),
       ('1fbcb7e3-4be6-40c1-98af-be5ed2c4a235', '9188f653-34ca-4d3c-8d16-c015104892a0'),
       ('ad41f6dd-5018-4660-8814-1825f2465a31', '9188f653-34ca-4d3c-8d16-c015104892a0'),
       ('ad41f6dd-5018-4660-8814-1825f2465a31', '713bc898-d4ec-4d45-836e-98f8e646d5f3')
;
