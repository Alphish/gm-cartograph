function CartographLinkProvider() constructor {
    static provide = function(_type, _instance) {
        return new CartographLink();
    }
}
