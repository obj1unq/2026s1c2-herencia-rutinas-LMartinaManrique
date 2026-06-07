import personas.*
import gimnasia.*

class Club{
    const property predios = []

    method mejorPredioParaPersona(persona) {
        return predios.max({ predio => predio.caloriasTotalQuemadasDePersona(persona) })
    }

    method prediosTranquisParaPersona(persona){
        return predios.filter({predio => predio.esTranquiParaPersona(persona)})
    }

    method rutinasMasExigentesDePrediosParaPersona(persona){
        return predios.map({predio => predio.rutinasMasExigenteParaPersona(persona)})
    }
}

class Predio {
    const property rutinas = []


    method caloriasTotalQuemadasDePersona(persona) {
        return rutinas.sum({ rutina => rutina.caloriasQuemadas(persona.tiempo()) })
    }

    method rutinasMasExigenteParaPersona(persona) {
        return rutinas.max({ rutina => rutina.caloriasQuemadas(persona.tiempo()) })
    }


    method esTranquiParaPersona(persona) {
        return rutinas.any({ rutina => rutina.caloriasQuemadas(persona.tiempo()) < 500 })
    }
}