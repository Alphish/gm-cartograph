function CartographNodeProvider() constructor {
    static provide = function(_type, _instance) {
        return new CartographNode(_instance.x, _instance.y);
    }
}
