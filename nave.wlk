import personajes.*

object nave {
    const pasajeros = [neo, morfeo, trinity]

    method getPasajeros() {
        return pasajeros
    }
    method subirPasajero(unPasajero) {
        if (pasajeros.contains(unPasajero)) {
            self.error("El pasajero ya está en la nave")
        }
        else {
            pasajeros.add(unPasajero)
        }
    }
    method bajarPasajero(unPasajero) {
        if (!pasajeros.contains(unPasajero)) {
            self.error("El pasajero ya está en la nave")
        }
        else {
            pasajeros.remove(unPasajero)
        }
    }
    method pasajeroConMayorVit() {
        return pasajeros.max({c => c.getVitalidad()})
    }
    method pasajeroConMenorVit() {
        return pasajeros.min({c => c.getVitalidad()})
    }
    method estaEquilibrada() {
        return self.pasajeroConMayorVit().getVitalidad() < 2 * self.pasajeroConMenorVit().getVitalidad()
    }
    method estaElElegido() {
        return pasajeros.any({c => c.esElElegido()})
    }

    method chocar() {
        pasajeros.forEach({c => c.saltar()})
        pasajeros.clear()
    }
    method acelerar() {
        const pasajerosSinElegido = pasajeros.filter({c => !c.esElElegido()})
        pasajerosSinElegido.forEach({c => c.saltar()})
    }
}