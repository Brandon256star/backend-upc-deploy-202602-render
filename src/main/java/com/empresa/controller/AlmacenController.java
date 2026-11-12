package com.empresa.controller;

import java.util.List;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.empresa.entity.Almacen;
import com.empresa.service.AlmacenService;

import com.empresa.util.AppSettings;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/url/almacen")
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
@RequiredArgsConstructor
public class AlmacenController {

    private final AlmacenService service;

    @GetMapping
    public ResponseEntity<List<Almacen>> lista() {
        return ResponseEntity.ok(service.listaAlmacen());
    }

    @GetMapping("/{id}")
    public ResponseEntity<Almacen> buscaPorId(@PathVariable int id) {
        return service.buscaPorId(id)
                .map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Almacen> registra(@RequestBody Almacen obj) {
        return ResponseEntity.ok(service.insertaActualizaAlmacen(obj));
    }

    @PutMapping
    public ResponseEntity<Almacen> actualiza(@RequestBody Almacen obj) {
        return ResponseEntity.ok(service.insertaActualizaAlmacen(obj));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> elimina(@PathVariable int id) {
        service.eliminaAlmacen(id);
        return ResponseEntity.ok().build();
    }
}
