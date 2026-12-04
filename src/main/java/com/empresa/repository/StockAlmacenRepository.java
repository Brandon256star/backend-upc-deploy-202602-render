package com.empresa.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.empresa.dto.StockAlmacenReporteDto;
import com.empresa.entity.StockAlmacen;

public interface StockAlmacenRepository extends JpaRepository<StockAlmacen, Integer> {
	
	
	
    @Query("SELECT s FROM StockAlmacen s " +
           "WHERE (:idAlmacen = -1 OR s.almacen.idAlmacen = :idAlmacen) " +
           "AND (:idProducto = -1 OR s.producto.idProducto = :idProducto) " +
           "AND s.estado = '1'")
    List<StockAlmacen> consultaPorDosCampos(
            @Param("idAlmacen") int idAlmacen,
            @Param("idProducto") int idProducto);

    @Query("SELECT s.almacen.nombre AS almacen, " +
            "SUM(s.cantidad) AS cantidadTotal, " +
            "SUM(s.stockMinimo) AS stockMinimoTotal " +
            "FROM StockAlmacen s " +
            "WHERE s.estado = '1' " +
            "GROUP BY s.almacen.idAlmacen, s.almacen.nombre")
     List<StockAlmacenReporteDto> obtenerReporteGrafico();
}