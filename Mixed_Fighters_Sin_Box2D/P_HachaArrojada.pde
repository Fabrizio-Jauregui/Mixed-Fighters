// Hacha lanzada: viaja en línea recta y desaparece al chocar o salir de pantalla.
class HachaArrojada {
  float x;
  float y;
  float direccion;
  float velocidad;
  float ladoHitbox;
  float inicioVuelo;
  PImage sprite;
  boolean activa = true;

  HachaArrojada(float x, float y, float direccion, float velocidad, float ladoHitbox, PImage sprite) {
    this.x = x;
    this.y = y;
    this.direccion = direccion;
    this.velocidad = velocidad;
    this.ladoHitbox = ladoHitbox;
    this.sprite = sprite;
    inicioVuelo = millis();
  }

  void actualizar() {
    x += direccion * velocidad;

    if (x + ladoHitbox/2 < 0 || x - ladoHitbox/2 > width) {
      activa = false;
      return;
    }

    for (Plataforma plataforma : plataformas) {
      if (seSuperpone(
        x,
        y,
        ladoHitbox,
        ladoHitbox,
        plataforma.x,
        plataforma.y,
        plataforma.ancho,
        plataforma.alto
        )) {
        activa = false;
        return;
      }
    }

    if (tocaJugador(jugador1)) {
      jugador1.recibirDanio(danioHachaArrojada);
      activa = false;
      return;
    }

    if (tocaJugador(jugador2)) {
      jugador2.recibirDanio(danioHachaArrojada);
      activa = false;
    }
  }

  boolean tocaJugador(Jugador jugador) {
    return seSuperpone(
      x,
      y,
      ladoHitbox,
      ladoHitbox,
      jugador.posicion.x,
      jugador.posicion.y,
      jugador.ancho,
      jugador.alto
      );
  }

  boolean seSuperpone(
    float centroX1,
    float centroY1,
    float ancho1,
    float alto1,
    float centroX2,
    float centroY2,
    float ancho2,
    float alto2
    ) {
    return centroX1 + ancho1/2 > centroX2 - ancho2/2 &&
      centroX1 - ancho1/2 < centroX2 + ancho2/2 &&
      centroY1 + alto1/2 > centroY2 - alto2/2 &&
      centroY1 - alto1/2 < centroY2 + alto2/2;
  }

  void dibujar() {
    if (sprite != null) {
      float dimensionMaxima = ladoHitbox;
      float escalaSprite = dimensionMaxima / max(sprite.width, sprite.height);
      float anchoSprite = sprite.width * escalaSprite;
      float altoSprite = sprite.height * escalaSprite;
      float angulo = radians(
        (millis() - inicioVuelo) / 1000.0 * velocidadRotacionHachaArrojada
        );

      pushStyle();
      pushMatrix();
      translate(x, y);
      rotate(angulo);
      imageMode(CENTER);
      image(sprite, 0, 0, anchoSprite, altoSprite);
      popMatrix();
      popStyle();
    }

    if (mostrarHitboxes) {
      pushStyle();
      rectMode(CENTER);
      noFill();
      stroke(255, 170, 0);
      strokeWeight(2);
      rect(x, y, ladoHitbox, ladoHitbox);
      popStyle();
    }
  }
}

void actualizarHachasArrojadas() {
  for (int i = hachasArrojadas.size() - 1; i >= 0; i--) {
    HachaArrojada hacha = hachasArrojadas.get(i);
    hacha.actualizar();

    if (hacha.activa) {
      hacha.dibujar();
    } else {
      hachasArrojadas.remove(i);
    }
  }
}
