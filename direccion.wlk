import worldUNQ.*
import videojuegoGRUPO5.*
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
        const posicion = alumno.position()
        self.validarSiguienteParaAlumno(posicion)
        return self.mover(posicion)
    }

      method validarSiguienteParaAlumno(posicion) {
        if (!self.puedeAvanzarParaAlumno(posicion) || self.limiteSuperiorParaAlumno(posicion)) {
            self.error(self.mensajeDeError())
        }
      }  

       method puedeAvanzarParaAlumno(posicion) = self.puedeAvanzar(posicion)

        method limiteSuperiorParaAlumno(posicion) = posicion.y() == unq_Puerta.position().y()
    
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

    override method puedeAvanzarParaAlumno(posicion) = posicion.y() <= 8
    override method limiteSuperiorParaAlumno(posicion) = posicion.y()==8 and posicion.x()==5
    //posicion.y() == unq_Puerta.position().y() - 1 && posicion.x() != unq_Puerta.position().x()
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