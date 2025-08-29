class Drone {
  String id;
  double capacidadCargaKg;
  int autonomiaMin;

  Drone(
      this.id, 
      this.capacidadCargaKg, 
      this.autonomiaMin
      );

  // Método
  String mostrarFicha() {
    return "Drone ID: $id | Carga: ${capacidadCargaKg}kg | Autonomía: ${autonomiaMin}min";
  }
}

class DroneMaritimo extends Drone {
  String resistenciaCorrosion;

  DroneMaritimo(
      String id, 
      double capacidadCargaKg, 
      int autonomiaMin, 
      this.resistenciaCorrosion
      )
      : super(id, capacidadCargaKg, autonomiaMin);

  @override
  String mostrarFicha() {
    return super.mostrarFicha() + " | Resistencia: $resistenciaCorrosion";
  }
}

void main() {
  var dron1 = Drone("D001", 5.5, 40);
  print(dron1.mostrarFicha());

  var dronMar = DroneMaritimo("DM01", 8.0, 60, "Alta");
  print(dronMar.mostrarFicha());
}
