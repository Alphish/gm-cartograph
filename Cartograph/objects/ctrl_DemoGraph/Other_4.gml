search_nodes();

with (obj_DemoLink) event_user(0);
search_links();

array_foreach(graph.nodes, function(_node) {
    array_foreach(_node.outgoing_links, function(_link) {
        show_debug_message($"{_link.node_from.x},{_link.node_from.y} -> {_link.node_to.x},{_link.node_to.y}");
    });
});
