// Los tres primeros valores corresponden al orden de spritesArmas en setup().
final int TIPO_PISTOLA = 0;
final int TIPO_FUSIL = 1;
final int TIPO_HACHA = 2;
final int TIPO_PUNOS = -1;
final int TIPO_SIN_ARMA_FUEGO = -1;

final int capacidadMunicionPistola = 12;
final int capacidadMunicionFusil = 25;
final int duracionPoseDisparo = 500;
final int danioProyectil = 10;
final int danioBalaFusil = danioProyectil / 2;
final float tamanoBala = 6;
final float velocidadBala = 18;
final int danioHachaArrojada = 20;
final float multiplicadorVelocidadHachaArrojada = 1.5;
final float proporcionLadoHitboxHachaArrojada = 1.0;
final float velocidadRotacionHachaArrojada = 720;
final float margenSalidaHachaArrojada = 1;
final int danioGranada = 20;
final int recargaGranada = 15000;
final float alcanceGranadaEnAlturasJugador = 2;
final float radioExplosionGranadaEnAlturasJugador = 2;
final int duracionDestelloGranada = 150;
final float proporcionAltoSpriteGranada = 0.5;
final float margenSalidaGranada = 1;

PImage obtenerSpriteArma(int tipoArma) {
  if (tipoArma < 0 || tipoArma >= spritesArmas.length) {
    return null;
  }

  return spritesArmas[tipoArma];
}
