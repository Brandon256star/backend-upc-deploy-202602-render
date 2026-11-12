package com.empresa.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.empresa.entity.Almacen;

public interface AlmacenRepository extends JpaRepository<Almacen, Integer> {
}
