object amigo1 {
    var rescatado = false
    var property position = game.at(4, 4)
    method image() = "amig1.png"

    method serRescatado() {
        rescatado = true
    }

    method respawn() {
        rescatado = false
        const x = 0.randomUpTo(game.width()).truncate(0)
        const y = 0.randomUpTo(game.height()).truncate(0)
        position = game.at(x, y)
    }
}