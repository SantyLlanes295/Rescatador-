import jugador.*
object contador {
    const position = game.at(5, 0)
    method position() = position 
    method text() = "Rescates: " + jugador.rescatescont()
}