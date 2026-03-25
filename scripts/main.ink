// ink.economy v0.1.0
print("ink.economy loaded!")

fun on_balance(player) {
    return eco_balance(player)
}

fun on_give(player, amount) {
    return eco_give(player, amount)
}

fun on_take(player, amount) {
    return eco_take(player, amount)
}

fun on_set(player, amount) {
    return eco_set(player, amount)
}

fun on_transfer(sender, to, amount) {
    return eco_transfer(sender, to, amount)
}

fun on_top(n) {
    return eco_top(n)
}
