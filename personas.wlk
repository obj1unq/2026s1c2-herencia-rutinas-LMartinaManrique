import gimnasia.*

class Persona{

    var property pesoActual

    method realizarRutina(rutina){
        if (self.puedeHacerRutina(rutina)){
         pesoActual = pesoActual - self.kilosPerdidos(rutina)
        }
        else{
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

    var property tiempo

    override method tiempo() = tiempo
    override method kilosPorCalorias() = 7000

    override method puedeHacerRutina(rutina){
        return pesoActual > 50
    }
}

class PersonaAtleta inherits Persona{

    const property tiempo = 90
    
    override method kilosPorCalorias() = 8000

    override method kilosPerdidos(rutina){
        return super(rutina) -1
    }

    override method puedeHacerRutina(rutina) {
        return rutina.caloriasQuemadas(self.tiempo()) > 10000
    }

}