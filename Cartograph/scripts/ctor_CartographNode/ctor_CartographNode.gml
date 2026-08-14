/// @arg {Real} x
/// @arg {Real} y
function CartographNode(_x, _y) constructor {
    x = _x;
    y = _y;
    
    graph = undefined;
    outgoing_links = [];
    incoming_links = [];
    all_links = [];
    
    /// @arg {Struct.Cartograph} graph
    static link_graph = function(_graph) {
        graph = _graph;
        array_push(graph.nodes, self);
    }
}
