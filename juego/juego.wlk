import jugador.*
import amigo1.*
import barra.*
import wollok.game.*
import contador.*
import piedras.*


object gameover{
    const position = game.center()
    method position() = position
    method text () = "Game Over"

}
object juego {

    method iniciar(){
        piedraAtravesable.respawn()
        piedraSolida.respawn()

        game.addVisualCharacter(jugador)
        game.addVisual(amigo1)
        game.addVisual(contador)
        game.addVisual(barra)
        game.addVisual(piedraSolida)
        game.addVisual(PiedraAtravesable)
    }
    
   

    method finalizar(){
        game.onTick(1000, "vida", {
        barra.actualizar()
        if (barra.vacio()) {
           game.addVisual(gameover)
           game.say(amigo1, "game over")
           game.say(jugador, "game over")
           game.schedule(800, {game.stop()})
        }
    })
    }

    
}