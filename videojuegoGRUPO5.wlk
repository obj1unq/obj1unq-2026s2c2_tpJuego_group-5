import cronometro.*
import wollok.game.*
import estado.*
import juego.*

// =====================================================================
//  ALUMNO: PERSONAJE PRINCIPAL
// =====================================================================


object alumno {
    var property position = game.at(4,0)
    var property salida = unq_Puerta
    var controles = controlesNormales
    var property estado = vivo
    var property spawn = game.at(4,0)
    var property objetivo = unq_Puerta  
	var tieneParaguas = false                               //se agrego para configurar el paraguas
    var paraguasAbierto = false                             //se agrego para configurar el paraguas

    method image() = "estudiante" + self.sufijoParaguas() + "_" + estado.cuantasVidasHay() + "vida.png"

    // no existe estudianteParaguas_0vida.png, asi que sin vidas se muestra el personaje normal
    method sufijoParaguas() = if (self.paraguasAbierto()) "Paraguas" else ""

    // ---- paraguas ----
    method tieneParaguas() = tieneParaguas
    method paraguasAbierto() = paraguasAbierto && estado.cuantasVidasHay() > 0   // la lluvia puede consultar esto
    method conseguirParaguas() { tieneParaguas = true }
    method sinParaguas() {
        tieneParaguas = false
        paraguasAbierto = false
    }
    method alternarParaguas() {
        if (tieneParaguas) { paraguasAbierto = !paraguasAbierto }                               //hasta aca necesita para implementar el paraguas
    }

	method anunciarDerrota() {
        game.say(self, "me morí") 
        self.derrotado()
	}

     method empezarEn(posicion) {
        spawn = posicion
        controles = controlesNormales
        self.volverAlInicio()
    }

	method volverAlInicio() {position = spawn}


	method mover(direccion) {
        estado.mover(self, controles.mover(direccion))
    }

    method invertirControles() { controles = controles.alternar() } 
	
    method derrotado(){estado = muerto} 

    method reinicio() {
        estado.reiniciar()
        controles = controlesNormales
        self.volverAlInicio()
    }
	//interacciones con colisiones:
	method interactuar(algo){
		algo.interaccion(self)
    }
     //interaccion con vehiculo: serAtropelladoPorVehiculo
    method serAtropelladoPorVehiculo(vidasPerdidas) {
		estado.perderVidas(self,vidasPerdidas)
	}

    //interaccion choco con el objeto fondo que esta en (0,0):
    method interaccionConObjetoEstetico(){}
    //interacciones futuras:

   method serContenidoPorMultitud(cantidadTiempo){
        cronometro.perderTiempo(cantidadTiempo)
    }

    method irAlBorde(direccion){
       position = game.at(direccion.opuesto().posicionInicial(), position.y())
    }

    method irAPosicionAleatoria() {                                    
        position = game.at(0.randomUpTo(game.width()).truncate(0),
                           0.randomUpTo(salida.position().y()).truncate(0)
        )

    }
}



// =====================================================================
//  META: FINAL DEL JUEGO
// =====================================================================
/*
object unq_Puerta {
    var property position = game.at(5,6)
    var llegando = false
    var property mensajeDeLlegada = "¡Llegué a la UNQ!"                         //nueva variable
    method agregarObjetivo(){game.addVisual(self)}
    method interaccion(macaquito) {
        if (macaquito.objetivo() == self && !llegando) {
            llegando = true
            game.say(macaquito, mensajeDeLlegada)
            game.schedule(1500, { => llegando = false                           //aca espera un poco, para que se vea que el personaje dice que llego a la unq
                gestorDeEtapas.avanzar()
            })
        }
    }
}

object apuntes{
    var property position = game.at(2,0)
    method image() = "paraguas-apuntes.png"                                     //modigique la imagen
    method agregarObjetivo() { game.addVisual(self) }
     method interaccion(macaquito) { 
        game.removeVisual(self)
        macaquito.conseguirParaguas()                                           //cambia el estado 
        game.say(macaquito, "tengo los apuntes y el paraguas (P), ahora puedo ir a rendir")
        macaquito.objetivo(unq_Puerta)
        macaquito.objetivo().agregarObjetivo()
        macaquito.spawn(macaquito.position())
        }
}

object puerta_Aula {
    var property position = game.at(5,8)
    var llegando = false
    var property mensajeDeLlegada = "¡Llegué al Aula!"                         //nueva variable
    method agregarObjetivo(){game.addVisual(self)}
    method interaccion(macaquito) {
        if (macaquito.objetivo() == self && !llegando) {
            llegando = true
            game.say(macaquito, mensajeDeLlegada)
            game.schedule(2500, { => llegando = false                           //aca espera un poco, para que se vea que el personaje dice que llego a la unq
                gestorDeEtapas.avanzar()
            })
        }
    }
}

*/


object apuntes inherits Objetivo{
override method mensajeDeLlegada() = "tengo los apuntes y el paraguas (P), ahora puedo ir a rendir"
method image() = "paraguas-apuntes.png"   
override method interaccion(macaquito){
        game.removeVisual(self)
        macaquito.conseguirParaguas() 
        game.say(macaquito, self.mensajeDeLlegada())
         macaquito.objetivo(unq_Puerta)
        macaquito.objetivo().agregarObjetivo()
        macaquito.spawn(macaquito.position())
    }
override method position() = game.at(2,0)
}

class Objetivo{
method mensajeDeLlegada()
method agregarObjetivo(){game.addVisual(self)}
method interaccion(macaquito)
method position()
}

class Puerta inherits Objetivo {
    var estado = sinLlegar
     override method interaccion(macaquito) {
        if (macaquito.objetivo() == self) {
            estado.efecto(self, macaquito)
        }
    }

    method llegando(macaquito) {
        estado = llega
        game.say(macaquito, self.mensajeDeLlegada())
        game.schedule(1500, { => self.llego() })
    }

    method llego() {
        estado = sinLlegar                   // queda lista por si se vuelve a jugar el nivel
        gestorDeEtapas.avanzar()
    }
    
}

object sinLlegar {
    method efecto(puerta, macaquito) { puerta.llegando(macaquito) }
}

object llega {
    method efecto(puerta, macaquito) {}    
}

object unq_Puerta inherits Puerta {
    override method position() = game.at(5, 6)
    override method mensajeDeLlegada() = "¡Llegué a la UNQ!"
}

object puerta_Aula inherits Puerta {
    override method position() = game.at(5, 8)
    override method mensajeDeLlegada() = "¡Llegué al Aula!"
}

