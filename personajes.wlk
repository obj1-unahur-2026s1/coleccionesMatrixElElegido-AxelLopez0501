import nave.*

object neo {
    var energia = 100

    method getVitalidad() {
        return energia / 10
    }
    method saltar() {
        energia /= 2
    }
    method esElElegido() {
        return true
    }
    method subirseALaNave() {
        nave.subirPasajero(self)
    }
    method bajarseDeLaNave() {
        nave.bajarPasajero(self)
    }
}

object morfeo {
    var vitalidad = 8
    var estaDescansado = true

    method getVitalidad() {
        return vitalidad
    }
    method saltar() {
        estaDescansado = !estaDescansado
        vitalidad -= 1
    }
    method esElElegido() = false
    method subirseALaNave() {
        nave.subirPasajero(self)
    }
    method bajarseDeLaNave() {
        nave.bajarPasajero(self)
    }
}

object trinity {
    method getVitalidad() {
        return 0
    }
    method saltar() {}
    method esElElegido() = false
    method subirseALaNave() {
        nave.subirPasajero(self)
    }
    method bajarseDeLaNave() {
        nave.bajarPasajero(self)
    }
}