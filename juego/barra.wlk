object barra {
    const total = 10
    var actual = 10

    method ganarVida(segs) {
        actual = actual + segs
        if (actual > total) {
            actual = total
        }
    }

    method perderVida(segs) {
        actual = actual - segs
        if (actual < 0) {
            actual = 0
        }
    }

    method vacio() = actual <= 0
    method porcentaje() = (actual * 100) / total
    method position() = game.at(1, 0)
    method text() = "Vida: " + actual

    method actualizar() {
        self.perderVida(1)
    }
    

}
