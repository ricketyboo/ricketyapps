-- Add down migration script here
DROP TRIGGER set_updated_at ON graph_links;
DROP TABLE graph_links;

DROP TRIGGER set_updated_at ON graph_nodes;
DROP TABLE graph_nodes;

DROP TRIGGER set_updated_at ON graph_graphs;
DROP TABLE graph_graphs;