const { guardarArchivo, eliminar } = require("./archivos")

async function limpiar(lista) {
  for (const archivo of lista) {
    try {
      await eliminar(archivo.destino, archivo.nombre, archivo.privado)
    } catch (error) {
      console.error("No se pudo eliminar el archivo", archivo.nombre, error)
    }
  }
}

async function guardarLote(entradas, destino, tipos = ["imagen"], opciones) {
  const guardados = []
  try {
    for (const entrada of entradas) {
      guardados.push(await guardarArchivo(entrada, destino, tipos, opciones))
    }
    return guardados
  } catch (error) {
    await limpiar(guardados)
    throw error
  }
}

module.exports = { limpiar, guardarLote }
