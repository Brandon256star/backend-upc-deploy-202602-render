package com.empresa.service;

import java.util.List;
import java.util.Optional;

import com.empresa.entity.Almacen;

public interface AlmacenService {
    List<Almacen> listaAlmacen();
    Almacen insertaActualizaAlmacen(Almacen obj);
    Optional<Almacen> buscaPorId(int id);
    void eliminaAlmacen(int id);
}
