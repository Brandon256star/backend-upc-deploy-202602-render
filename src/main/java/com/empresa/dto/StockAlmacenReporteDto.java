package com.empresa.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
public class StockAlmacenReporteDto {

	private String almacen;
    private Long cantidadTotal;
    private Long stockMinimoTotal;
	
    
    public StockAlmacenReporteDto(String almacen, Long cantidadTotal, Long stockMinimoTotal) {
        this.almacen = almacen;
        this.cantidadTotal = cantidadTotal != null ? cantidadTotal : 0L;
        this.stockMinimoTotal = stockMinimoTotal != null ? stockMinimoTotal : 0L;
    }
}
