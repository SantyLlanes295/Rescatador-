object jugador {
    var rescates = 0
    method howareYou() = "Te rescaté pa"
    method image() = "juga1.png"
    var property position = game.origin()

    method rescatar(amigo) {
        rescates += 1
        amigo.serRescatado()
    }

    method rescatescont() = rescates
    //method Rescatess() = "" + rescates
}
