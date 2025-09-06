CREATE TABLE graph_graphs
(
    id         UUID PRIMARY KEY     DEFAULT gen_random_uuid(),
    owner_id   UUID references users (id),
    name       VARCHAR,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NULL
);

CREATE TABLE graph_nodes
(
    id         UUID PRIMARY KEY     DEFAULT gen_random_uuid(),
    graph_id   UUID references graph_graphs (id),
    name       VARCHAR,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NULL
);

CREATE TABLE graph_links
(
    from_node_id UUID references graph_nodes (id) NOT NULL,
    to_node_id   UUID references graph_nodes (id) NOT NULL,
    PRIMARY KEY (from_node_id, to_node_id)
);

CREATE TRIGGER set_updated_at
    BEFORE UPDATE
    ON graph_graphs
    FOR EACH ROW
EXECUTE FUNCTION update_modified_column();

CREATE TRIGGER set_updated_at
    BEFORE UPDATE
    ON graph_nodes
    FOR EACH ROW
EXECUTE FUNCTION update_modified_column();

CREATE TRIGGER set_updated_at
    BEFORE UPDATE
    ON graph_links
    FOR EACH ROW
EXECUTE FUNCTION update_modified_column();


