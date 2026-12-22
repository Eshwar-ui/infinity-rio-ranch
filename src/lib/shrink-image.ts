/** Same long-edge cap as scripts/optimize-images.mjs: nothing renders wider. */
const MAX_EDGE = 1600

/**
 * Downscales a photo in the browser before it is uploaded to Storage.
 *
 * CMS uploads have no build step behind them, so whatever is uploaded is what
 * every visitor downloads; camera originals put 26 MB on /gallery. Anything the
 * browser can't decode (HEIC outside Safari), or that wouldn't get smaller, is
 * returned untouched.
 */
export const shrinkImage = async (file: File): Promise<File> => {
  try {
    const bitmap = await createImageBitmap(file)
    const scale = Math.min(1, MAX_EDGE / Math.max(bitmap.width, bitmap.height))
    const canvas = document.createElement('canvas')
    canvas.width = Math.round(bitmap.width * scale)
    canvas.height = Math.round(bitmap.height * scale)
    canvas.getContext('2d')!.drawImage(bitmap, 0, 0, canvas.width, canvas.height)
    bitmap.close()
    // PNG may carry transparency, which JPEG would fill with black.
    const type = file.type === 'image/png' ? 'image/webp' : 'image/jpeg'
    const blob = await new Promise<Blob | null>((done) => canvas.toBlob(done, type, 0.82))
    if (!blob || blob.size >= file.size) return file
    const ext = blob.type.split('/')[1].replace('jpeg', 'jpg')
    return new File([blob], `${file.name.replace(/\.[^.]+$/, '')}.${ext}`, { type: blob.type })
  } catch {
    return file
  }
}
