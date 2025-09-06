use uuid::Uuid;
use welds::WeldsModel;

#[derive(Debug, WeldsModel)]
#[welds(table = "graph_graphs")]
pub struct Graph {
    #[welds(primary_key)]
    pub id: Uuid,
    pub owner_id: Uuid,
    pub name: String,
    #[welds(readonly)]
    pub created_at: chrono::DateTime<chrono::Utc>,
    #[welds(readonly)]
    pub updated_at: Option<chrono::DateTime<chrono::Utc>>,
}

#[derive(Debug, WeldsModel)]
#[welds(table = "graph_nodes")]
pub struct Node {
    #[welds(primary_key)]
    pub id: Uuid,
    pub graph_id: Uuid,
    pub name: String,
    #[welds(readonly)]
    pub created_at: chrono::DateTime<chrono::Utc>,
    #[welds(readonly)]
    pub updated_at: Option<chrono::DateTime<chrono::Utc>>,
}

#[derive(Debug, WeldsModel)]
#[welds(table = "graph_links")]
pub struct Link {
    // todo: deal with lack of composite primary keys
    //  https://github.com/weldsorm/welds/issues/58
    pub from_node_id: Uuid,
    pub to_node_id: Uuid,
}
