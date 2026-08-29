/*
GATO
comer(raton)
correr(metros)
velocidadMaxima->depende de la energia que tenga
energia
var energia:50
estaFeliz->su energia es > a 50 
*/
object tom {
    var energia=50

method energia(){return energia}      //-> es necesario este metodo de consulta ya que lo piden en caso de prueba
method comer(raton){energia=energia + 12 + raton.peso()}
method correr(metros) {energia=energia - (metros / 2)}

method velocidadMaxima(){return 5 + energia/10}

method estaFeliz(){return energia > 50 }

method puedeCazar(distancia){return self.energia() > distancia / 2}

method cazar(raton,distancia){
    if(self.puedeCazar(distancia)){
        self.correr(distancia)
        self.comer(raton)
    } 
}
}
/*
RATON 1
var edad=2 (puede cumplir años)
peso=edad * 20

*/
object jerry {
    var edad = 2

method edad(){return edad}
method cumplirAños(){edad = edad + 1}

method peso(){return edad * 20}
}
/*
RATON 2
peso 35 SIEMPRE
*/
object nibbles {
    const peso=35

    method peso(){return peso}
}

object perez {
    const peso=40
    const pesoPorDiente=0.1
    var cantidadDeDientes=5
    
    method peso(){return peso + (cantidadDeDientes * pesoPorDiente)}
    
    method cantidadDeDientes(){return cantidadDeDientes}
    method recolectarDiente(cantidad){cantidadDeDientes=cantidadDeDientes + cantidad}
}