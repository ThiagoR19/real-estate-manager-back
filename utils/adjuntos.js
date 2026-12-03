const { guardarArchivo, eliminar } = require("./archivos")

async function limpiarLotes(archivos) {
  for (const archivo of archivos) {
    try {
      await eliminar(archivo.destino, archivo.nombre, archivo.privado)
    } catch (error) {
      console.error("No se pudo eliminar el archivo", archivo.nombre, error)
    }
  }
}

async function guardarLote(archivos, destino, tipos = ["imagen"], privado) {
  const guardados = []
  try {
    for (const archivo of archivos) {
      guardados.push(await guardarArchivo(archivo, destino, tipos, privado))
    }
    return guardados
  } catch (error) {
    await limpiarLotes(guardados)
    throw error
  }
}

module.exports = { limpiarLotes, guardarLote }
