package com.empresa.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.empresa.entity.Almacen;
import com.empresa.repository.AlmacenRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class AlmacenServiceImpl implements AlmacenService {

    private final AlmacenRepository repository;

    @Override
    public List<Almacen> listaAlmacen() {
        return repository.findAll();
    }

    @Override
    public Almacen insertaActualizaAlmacen(Almacen obj) {
        if (obj.getEstado() == null) {
            obj.setEstado("1");
        }
        return repository.save(obj);
    }

    @Override
    public Optional<Almacen> buscaPorId(int id) {
        return repository.findById(id);
    }

    @Override
    public void eliminaAlmacen(int id) {
        repository.deleteById(id);
    }
}
