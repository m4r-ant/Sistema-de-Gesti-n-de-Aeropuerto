package com.example.backendaeropuerto;

import com.example.backendaeropuerto.controller.VueloController;
import com.example.backendaeropuerto.dto.VueloDto;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;

@SpringBootTest
@ActiveProfiles("demo")
class BackendAeropuertoApplicationTests {

    @Autowired
    private VueloController vuelos;

    @Test
    void muestraUnVueloFicticioConAeronaveYPuerta() {
        VueloDto vuelo = vuelos.getAll().stream()
                .filter(item -> "DEMO101".equals(item.getNumeroVuelo()))
                .findFirst()
                .orElseThrow();

        assertEquals("Programado", vuelo.getEstado());
        assertNotNull(vuelo.getIdAeronave());
        assertNotNull(vuelo.getIdPuerta());
    }
}
