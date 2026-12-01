const { randomUUID } = require("crypto")
const path = require("path")
const fs = require("fs/promises")
const sharp = require("sharp")
const { fallo, problema } = require("./res")

const FORMATOS_IMAGEN = ["jpeg", "png", "webp"]

const esPdf = (buffer) => buffer.subarray(0, 5).toString("latin1") === "%PDF-"

async function procesarImagen(buffer) {
  try {
    const imagen = sharp(buffer, { limitInputPixels: 40_000_000 })
    const { format } = await imagen.metadata()
    if (!FORMATOS_IMAGEN.includes(format)) {
      return null
    }
    return await imagen.rotate().resize({ width: 1600, height: 1600, fit: "inside", withoutEnlargement: true }).webp({ quality: 80 }).toBuffer()
  } catch {
    return null
  }
}

function rutaArchivo(destino, nombre, privado = false) {
  const carpetaRaiz = privado ? "storage" : "uploads"
  const raiz = path.resolve(__dirname, "..", carpetaRaiz)
  const carpeta = path.resolve(raiz, destino)
  if (!carpeta.startsWith(`${raiz}${path.sep}`) || !nombre || [".", ".."].includes(nombre) || path.basename(nombre) !== nombre || /[\\/:]/.test(nombre)) {
    throw new Error("Ruta de archivo inválida")
  }
  return path.join(carpeta, nombre)
}

async function eliminar(destino, nombre, privado = false) {
  if (!nombre) return
  await fs.rm(rutaArchivo(destino, nombre, privado), { force: true })
}

function enviarImagen(res, next, destino, nombre) {
  if (!nombre) return fallo(res, "NO_ENCONTRADO")

  const opciones = { headers: { "Cache-Control": "private, no-store" } }
  return res.sendFile(rutaArchivo(destino, nombre, true), opciones, (error) => {
    if (!error) return
    if (!res.headersSent && error.status === 404) return fallo(res, "NO_ENCONTRADO")
    return next(error)
  })
}


async function guardarArchivo(archivo, destino, tipos = ["imagen"], { privado = false } = {}) {
  if (!archivo) throw problema("SIN_ARCHIVO")
  if (archivo.truncated) throw problema("ARCHIVO_MUY_GRANDE")
  if (Array.isArray(archivo) || !Buffer.isBuffer(archivo.data) || !archivo.data.length) {
    throw problema("NO_FORMATO")
  }

  let contenido = null
  let extension, mimeType
  if (tipos.includes("pdf") && esPdf(archivo.data)) {
    contenido = archivo.data
    extension = ".pdf"
    mimeType = "application/pdf"
  } 
  else if (tipos.includes("imagen")) {
    contenido = await procesarImagen(archivo.data)
    extension = ".webp"
    mimeType = "image/webp"
  }
  if (!contenido) throw problema("NO_FORMATO")

  const nombre = `${randomUUID()}${extension}`
  const nombreOriginal = path.basename(String(archivo.name || "documento.pdf").replace(/\\/g, "/")).slice(0, 255) || nombre
  let ruta
  try {
    ruta = rutaArchivo(destino, nombre, privado)
    await fs.mkdir(path.dirname(ruta), { recursive: true })
    await fs.writeFile(ruta, contenido)
  } catch (error) {
    if (ruta) {
      try { await fs.rm(ruta, { force: true }) }
      catch (errorLimpieza) { console.error("No se pudo limpiar el archivo incompleto", errorLimpieza) }
    }
    console.error("No se pudo guardar el archivo", error)
    throw problema("NO_GUARDADO")
  }
  return { nombre, nombreOriginal, mimeType, tamanioBytes: contenido.length, destino, privado }
}

module.exports = { guardarArchivo, eliminar, enviarImagen, rutaArchivo }
