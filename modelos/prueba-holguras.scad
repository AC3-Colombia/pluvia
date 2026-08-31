// =====================================================================
// Pluvia — pieza de prueba de holguras y de filo del borde
// Proyecto Pluvia (AC3) · Licencia CERN-OHL-S / CC-BY
// Escrito el 30-ago-2026 por el asistente de Leonardo Gutierrez.
//
// PARA QUE SIRVE
// Cada impresora 3D deja las piezas un poco mas gruesas o mas delgadas
// de lo que dice el modelo. Antes de imprimir el pluviometro hay que
// saber CUANTA holgura necesita la suya, o las piezas quedan flojas o
// no entran. Esto se imprime una vez y ese numero sirve para siempre.
//
// COMO SE USA
//  1. Imprimir con el MISMO material, la MISMA boquilla y la MISMA
//     altura de capa con que van a imprimir el pluviometro.
//  2. Probar el pin en cada uno de los cinco agujeros, del 1 al 5.
//  3. El bueno es el primero que entra a mano, con algo de roce, sin
//     martillo y sin quedar bailando.
//  4. Anotar ese numero y pasarmelo: con el ajusto los encajes del
//     pluviometro y las piezas entran a la primera.
//
// Se abre con OpenSCAD (gratis, openscad.org): Archivo > Abrir,
// luego F6 para renderizar y Exportar como STL.
// =====================================================================

// ---- Parametros (se pueden cambiar) ----
diam_pin   = 10;    // diametro del pin de prueba, en mm
holguras   = [0.1, 0.2, 0.3, 0.4, 0.5];  // holguras a probar, en mm
alto_placa = 8;     // grosor de la placa con los agujeros
alto_pin   = 14;    // largo del pin
paso       = 20;    // separacion entre agujeros
margen     = 12;    // borde de la placa

// ---- Placa con los cinco agujeros ----
ancho_placa = paso * len(holguras) + margen;
largo_placa = 30;

module placa_holguras() {
    difference() {
        cube([ancho_placa, largo_placa, alto_placa]);

        // los agujeros, cada uno con su holgura
        for (i = [0 : len(holguras) - 1]) {
            translate([margen/2 + paso/2 + i*paso, largo_placa/2 + 3, -1])
                cylinder(h = alto_placa + 2,
                         d = diam_pin + holguras[i],
                         $fn = 96);
        }

        // el numero de cada agujero, hundido en la placa
        for (i = [0 : len(holguras) - 1]) {
            translate([margen/2 + paso/2 + i*paso, 5, alto_placa - 0.6])
                linear_extrude(height = 1)
                    text(str(i + 1), size = 6, halign = "center", valign = "baseline");
        }
    }
}

// ---- Pin de prueba ----
// Lleva una pestana abajo para poder agarrarlo con los dedos.
module pin_prueba() {
    cylinder(h = 2, d = diam_pin + 8, $fn = 96);          // pestana
    cylinder(h = alto_pin, d = diam_pin, $fn = 96);        // pin
}

// ---- Muestra del borde del colector ----
// Un pedazo recto de la pared que termina en filo, para ver si la
// impresora es capaz de dejar el borde limpio. El borde del colector
// es la pieza de precision de todo el pluviometro: si sale con rebaba,
// el diametro real cambia y con el toda la medicion.
module muestra_borde(largo = 40, pared = 3, alto = 15) {
    rotate([90, 0, 0])
        linear_extrude(height = largo)
            polygon(points = [
                [0, 0],
                [pared, 0],
                [pared, alto - 4],
                [pared/2, alto],      // el filo
                [0, alto - 4]
            ]);
}

// ---- Distribucion en la cama ----
placa_holguras();

translate([15, largo_placa + 25, 0]) pin_prueba();
translate([45, largo_placa + 25, 0]) pin_prueba();

translate([70, largo_placa + 55, 0]) muestra_borde();
