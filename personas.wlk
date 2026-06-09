import gimnasia.*

class Persona{

    var property pesoActual

    method realizarRutina(rutina){
        self.verificarRutina(rutina)
        pesoActual = pesoActual - self.kilosPerdidos(rutina)
    }

    method verificarRutina(rutina){
        if(not self.puedeHacerRutina(rutina)){
            self.error("esta persona la puede palmar con esta rutina.")
        }
    }


    method tiempo()
    
    method kilosPerdidos(rutina){
        return rutina.caloriasQuemadas(self.tiempo()) / self.kilosPorCalorias()
    }
    method kilosPorCalorias()

    method puedeHacerRutina(rutina)
}

class PersonaSedentaria inherits Persona{

    const tiempo


    override method tiempo() = tiempo
    override method kilosPorCalorias() = 7000

    override method puedeHacerRutina(rutina){
        return pesoActual > 50
    }
}

class PersonaAtleta inherits Persona{

    const tiempo = 90

    override method tiempo() {
      return tiempo
    }
    
    override method kilosPorCalorias() = 8000

    override method kilosPerdidos(rutina){
        return super(rutina) -1
    }

    override method puedeHacerRutina(rutina) {
        return rutina.caloriasQuemadas(self.tiempo()) > 10000
    }

}