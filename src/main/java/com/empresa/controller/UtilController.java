package com.empresa.controller;

import java.util.List;

import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

import com.empresa.entity.DataCatalogo;
import com.empresa.service.DataCatalogoService;
import com.empresa.util.AppSettings;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/util")
@RequiredArgsConstructor
@CrossOrigin(AppSettings.URL_CROSS_ORIGIN)
public class UtilController {

	private final DataCatalogoService dataCatalogoService;

	@GetMapping("/listaCategoriaDeProducto")
	@ResponseBody
	public List<DataCatalogo> listaCategoriaDeProducto() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_01_CATEGORIA_DE_PRODUCTO);
	}

	@GetMapping("/listaTipoDeMovimiento")
	@ResponseBody
	public List<DataCatalogo> listaTipoDeMovimiento() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_02_TIPO_DE_MOVIMIENTO);
	}

	@GetMapping("/listaUnidadDeMedida")
	@ResponseBody
	public List<DataCatalogo> listaUnidadDeMedida() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_03_UNIDAD_DE_MEDIDA);
	}

	@GetMapping("/listaEstadoDeMovimiento")
	@ResponseBody
	public List<DataCatalogo> listaEstadoDeMovimiento() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_04_ESTADO_DE_MOVIMIENTO);
	}

	@GetMapping("/listaUbicacion")
	@ResponseBody
	public List<DataCatalogo> listaUbicacion() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_05_UBICACION);
	}

	@GetMapping("/listaTipoDeAlmacen")
	@ResponseBody
	public List<DataCatalogo> listaTipoDeAlmacen() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_06_TIPO_DE_ALMACEN);
	}

	@GetMapping("/listaTipoDeProveedor")
	@ResponseBody
	public List<DataCatalogo> listaTipoDeProveedor() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_07_TIPO_DE_PROVEEDOR);
	}

	@GetMapping("/listaCondicionDePago")
	@ResponseBody
	public List<DataCatalogo> listaCondicionDePago() {
		return dataCatalogoService.listaDataCatalogo(AppSettings.CATALOGO_08_CONDICION_DE_PAGO);
	}
}