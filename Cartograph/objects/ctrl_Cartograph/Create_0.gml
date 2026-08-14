graph = new Cartograph();

node_provider = new CartographNodeProvider();
link_provider = new CartographLinkProvider();

search_nodes = function(_instances = undefined) {
    if (is_undefined(_instances)) {
        _instances = [];
        with (obj_CartographNode) {
            array_push(_instances, id);
        }
    }
    
    for (var i = 0, _count = array_length(_instances); i < _count; i++) {
        var _instance = _instances[i];
        _instance.node = node_provider.provide(_instance.node_type, _instance);
        _instance.node.link_graph(graph);
    }
}

search_links = function(_instances = undefined) {
    if (is_undefined(_instances)) {
        _instances = [];
        with (obj_CartographLink) {
            array_push(_instances, id);
        }
    }
    
    for (var i = 0, _count = array_length(_instances); i < _count; i++) {
        var _instance = _instances[i];
        _instance.link = link_provider.provide(_instance.link_type, _instance);
        _instance.link.link_nodes(_instance.instance_from.node, _instance.instance_to.node);
    }
}
