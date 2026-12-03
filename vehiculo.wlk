import videojuegoGRUPO5.*
import cronometro.*
/*=====================================================================
  VEHICULO: clase abstracta que representa un vehiculo en el juego.
  ====================================================================*/

class Obstaculo {
    const carril
    var property position = carril.posicionInicial()
    const tick = game.tick(self.intervaloEnMs(), { self.avanzar() }, false)

    method intervaloEnMs()
    method nombre()
    method vidasQueQuita()
    method movimiento(){position = carril.direccion().siguiente(position)}
    method cantidadPorViaje()

    method image() = self.nombre() + "_" + carril.direccion().nombre() + ".png"

    method empezarARecorrer() { tick.start() }

    method avanzar() {
        if (carril.direccion().puedeAvanzar(position)){
                self.movimiento()            
        } else {
            tick.stop()
            carril.retirarVehiculoYComenzarNuevoViaje(self)
        }
    }

    //mensaje de colisión contra el alumno
    method interaccion(alumno) {
        alumno.serAtropelladoPorVehiculo(self.vidasQueQuita())
        self.chocar(alumno)
    }

    method chocar(alumno){alumno.volverAlInicio()}
}

class Auto inherits Obstaculo {
    override method intervaloEnMs() = 200.randomUpTo(500)
    override method nombre() = "auto"
    override method vidasQueQuita() = 1
    override method cantidadPorViaje() = 1
}

class Moto inherits Obstaculo {
    var subiendo = true
    override method intervaloEnMs() = 190.randomUpTo(320)
    override method nombre() = "moto"
    override method vidasQueQuita() = 1
     override method movimiento(){
        const siguienteX = carril.direccion().siguiente(position).x()
        const filaDeArriba = (carril.fila() + 1).min(4)
        const nuevaY = if (subiendo) filaDeArriba else carril.fila()
        position = game.at(siguienteX, nuevaY)
        subiendo = !subiendo
        }
    override method cantidadPorViaje() = 1.randomUpTo(2)
     override method chocar(alumno){          
        alumno.invertirControles()
    }
}

class Camion inherits Obstaculo {
    override method intervaloEnMs() = 300.randomUpTo(600)
    override method nombre() = "camion"
    override method vidasQueQuita() = 2
    override method cantidadPorViaje() = 1.randomUpTo(2)
    override method chocar(alumno){
        alumno.irAlBorde(carril.direccion())
    }
}
    
class Colectivo inherits Obstaculo {
    override method intervaloEnMs() = 400.randomUpTo(800)
    override method nombre() = "colectivo"
    override method vidasQueQuita() = 2
    override method cantidadPorViaje() = 1.randomUpTo(3)
    override method chocar(alumno){alumno.irAPosicionAleatoria()}
}

class Persona inherits Obstaculo {
    const modelo                                  // 2, 3, 4 o 5

    override method intervaloEnMs() = 200.randomUpTo(500)
    override method nombre() = "persona"
    override method image() = "personaje " + modelo.stringValue() + "_" + carril.direccion().nombre() + ".png"
    override method vidasQueQuita() = 0
    override method cantidadPorViaje() = 1
    method tiempoQueQuita() = 5


    override method interaccion(alumno) {
        alumno.serContenidoPorMultitud(self.tiempoQueQuita())
    }

    override method chocar(alumno) {
        cronometro.restar(self.tiempoQueQuita())

    }
}