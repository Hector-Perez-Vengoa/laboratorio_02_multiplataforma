class BicicletaSmart {
  String marca;
  String modelo;
  int anio;
  bool tieneGPS;
  bool tieneMonitorRitmo;

  // Constructor principal
  BicicletaSmart(
    this.marca, 
    this.modelo, 
    this.anio, 
    this.tieneGPS, 
    this.tieneMonitorRitmo
    );
  BicicletaSmart.basica(
    this.marca, 
    this.modelo, 
    this.anio
    )
      : tieneGPS = false,
        tieneMonitorRitmo = false;
  BicicletaSmart.premium(
    this.marca, 
    this.modelo, 
    this.anio
    )
      : tieneGPS = true,
        tieneMonitorRitmo = true;

  String descripcion() {
    return "BicicletaSmart $marca $modelo ($anio) | GPS: $tieneGPS | MonitorRitmo: $tieneMonitorRitmo";
  }
}

void main() {
  var bici1 = BicicletaSmart.basica("Giant", "Escape", 2022);
  print(bici1.descripcion());

  var bici2 = BicicletaSmart.premium("Specialized", "Turbo", 2023);
  print(bici2.descripcion());
}
