function CartographLink() constructor {
    node_from = undefined;
    node_to = undefined;
    
    static link_nodes = function(_from, _to) {
        node_from = _from;
        array_push(node_from.outgoing_links, self);
        array_push(node_from.all_links, self);
        
        node_to = _to;
        array_push(node_to.incoming_links, self);
        array_push(node_to.all_links, self);
    }
}
