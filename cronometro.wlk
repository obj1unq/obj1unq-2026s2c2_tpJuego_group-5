import nivel.*
import juego.*
import wollok.game.*

object cronometro {
    const property position = game.at(1, 9) //Ubicacion del cronometro
    const tiempoInicial = 30 //Indica el timepo restante que durara en segundos. 30 segundos
    var property tiempoRestante = tiempoInicial

    method text() {
        const segs = self.segundos()
        return self.minutos().stringValue() + ":" + self.segundosFormateados(segs)
    }

    method minutos() = tiempoRestante.div(60)
    method segundosFormateados(segundo) = if (segundo < 10) {"0" + segundo.stringValue() }else {segundo.stringValue()}
    method segundos() = tiempoRestante.rem(60)

    method iniciar() {
        game.addVisual(self)
         tiempoRestante = tiempoInicial 
        // resta 1 segundo
        game.onTick(1000, "descontarTiempo", { => self.perderUnSegundo() })
    }

     method descontarTiempo() { game.removeTickEvent("descontarTiempo") }

    method perderUnSegundo() {
        if (tiempoRestante > 0) {
            tiempoRestante -= 1
        } else {
            game.schedule(800, {self.tiempoAgotado()})
            //self.tiempoAgotado()
        }
    }

        method perderTiempo(segundos) {
        tiempoRestante = (tiempoRestante - segundos).max(0)
    }


     method restar(tiempo){
        if(tiempoRestante - tiempo <= 0){
            tiempoRestante = 0
        } else { tiempoRestante = tiempoRestante - tiempo}
    }

    method tiempoAgotado() {
         self.descontarTiempo()
        gestorDeEtapas.irA(pantallaTiempoAgotado)
    }
}
