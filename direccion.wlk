import worldUNQ.*
import videojuegoGRUPO5.*
import nivel.*
import juego.*
// =====================================================================
//  DIRECCIONES del PERSONAJE PRINCIPAL. Tambien son usadas para Carriles/Vehiculos
// =====================================================================
class Direccion{
    method nombre() 
    method texto()
    method mover(posicion)
    method puedeAvanzar(posicion)
    method opuesto()
    
    
    method mensajeDeError() = "No se puede mover" + self.texto()

      method siguiente(posicion) {
        self.validarSiguiente(posicion)
        return self.mover(posicion)
    }

      method validarSiguiente(posicion) {
        if (!self.puedeAvanzar(posicion)) {
            self.error(self.mensajeDeError())
        }
    }

      method siguienteParaAlumno(alumno) {
        self.validarSiguienteParaAlumno(alumno)
        return self.mover(alumno.position())
    }

      method validarSiguienteParaAlumno(alumno) {
        if (!self.puedeAvanzarParaAlumno(alumno) || self.limiteSuperiorParaAlumno(alumno)) {
            self.error(self.mensajeDeError())
        }
      }  

       method puedeAvanzarParaAlumno(alumno) = self.puedeAvanzar(alumno.position())

        method limiteSuperiorParaAlumno(alumno) = alumno.position().y() == alumno.salida().position().y()
    
}

object izquierda inherits Direccion {
    override method nombre() = "izquierda"
    override method texto() = "a la izquierda"
    override method mover(posicion) = posicion.left(1)
    override method puedeAvanzar(posicion) = posicion.x() > 0
    override method opuesto() = derecha


    method posicionInicial() = tablero.filaInicialDerecha()
}

object derecha inherits Direccion {
    override method nombre() = "derecha"
    override method texto() = "a la derecha"
    override method mover(posicion) = posicion.right(1)
    override method puedeAvanzar(posicion) = posicion.x() < tablero.filaInicialDerecha()
    override method opuesto() = izquierda

    method posicionInicial() = tablero.filaInicialIzquierda()

}
object arriba inherits Direccion {
    override method nombre() = "arriba"
    override method texto() = "hacia arriba"
    override method mover(posicion) = posicion.up(1)
    override method puedeAvanzar(posicion) = posicion.y() < tablero.topeTablero()

    override method puedeAvanzarParaAlumno(alumno) = alumno.position().y() < alumno.salida().position().y()
    override method limiteSuperiorParaAlumno(alumno) {
        const salida = alumno.salida().position()
        return alumno.position().y() == salida.y() - 1 && alumno.position().x() != salida.x()
    }
    override method opuesto() = abajo
}
object abajo inherits Direccion {
    override method nombre() = "abajo"
    override method texto() = "hacia abajo"
    override method mover(posicion) = posicion.down(1)
    override method puedeAvanzar(posicion) = posicion.y() > 0
    override method opuesto() = arriba

    // abajo no tiene límite superior
    override method limiteSuperiorParaAlumno(posicion) = false
}
    //method puedeAvanzarParaAlumno(alumno) no es necesario, asi que reutilizo el generico puedeAvanzarSiguiente()