class Piedra{
    var position = game.at(0, 0)
    method position() = position

    method image() = ""
    method atravesable() = false

    method colisinadoPor(personaje) {
        game.say(personaje, "No puedo pasarr")
        personaje.position = personaje.position.up(1)
    }
    method respawn() {
        const x = 0.randomUpTo(game.width()).truncate(0)
        const y = 0.randomUpTo(game.height()).truncate(0)
        position = game.at(x, y)
    }
}

class PiedraAtravesable inherits Piedra {
    override method atravesable() = true

    method colisinadoPor(personaje) {
        game.say(personaje, "Ay")
    }
}


/*class piedraAtravesable piedra {
    method image() = ""
    method atravesable() = true
    method colisinadoPor(personaje) {
        game.say(personaje, "Ay")
    }
}

class piedraSolida Piedra {
    method image() = ""
    method atravesable() = false

    method colisinadoPor(personaje) {
        game.say(personaje, "No puedo pasarr")
        personaje.position = personaje.position.up(1)
    }
}

const piedraAtravesable = PiedraAtravesable()
const piedraSolida = PiedraSolida