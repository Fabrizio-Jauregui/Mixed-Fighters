// Granada con trayectoria parabólica, explosión de impacto y destello breve.
class Granada {
  float x;
  float y;
  float velocidadX;
  float velocidadY;
  float gravedad;
  float anchoHitbox;
  float altoHitbox;
  float radioExplosion;
  float inicioDestello;
  PImage sprite;
  boolean detonada = false;
  boolean activa = true;

  Granada(
    float x,
    float y,
    float velocidadX,
    float velocidadY,
    float gravedad,
    float anchoHitbox,
    float altoHitbox,
    float altoJugador,
    PImage sprite
    ) {
    this.x = x;
    this.y = y;
    this.velocidadX = velocidadX;
    this.velocidadY = velocidadY;
    this.gravedad = gravedad;
    this.anchoHitbox = anchoHitbox;
    this.altoHitbox = altoHitbox;
    this.radioExplosion = altoJugador * radioExplosionGranadaEnAlturasJugador;
    this.sprite = sprite;
  }

  void actualizar() {
    if (detonada) {
      if (millis() - inicioDestello >= duracionDestelloGranada) {
        activa = false;
      }
      return;
    }

    velocidadY += gravedad;
    x += velocidadX;
    y += velocidadY;

    if (salioDelMundo()) {
      activa = false;
      return;
    }

    for (Plataforma plataforma : plataformas) {
      if (seSuperpone(
        x,
        y,
        anchoHitbox,
        altoHitbox,
        plataforma.x,
        plataforma.y,
        plataforma.ancho,
        plataforma.alto
        )) {
        detonar();
        return;
      }
    }

    if (tocaJugador(jugador1) || tocaJugador(jugador2)) {
      detonar();
    }
  }

  boolean salioDelMundo() {
    return x + anchoHitbox/2 < 0 ||
      x - anchoHitbox/2 > width ||
      y + altoHitbox/2 < 0 ||
      y - altoHitbox/2 > height;
  }

  boolean tocaJugador(Jugador jugador) {
    return seSuperpone(
      x,
      y,
      anchoHitbox,
      altoHitbox,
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

  void detonar() {
    if (detonada) {
      return;
    }

    detonada = true;
    inicioDestello = millis();
    daniarDentroDelRadio(jugador1);
    daniarDentroDelRadio(jugador2);
  }

  void daniarDentroDelRadio(Jugador jugador) {
    if (jugador.vida > 0 &&
      dist(x, y, jugador.posicion.x, jugador.posicion.y) <= radioExplosion) {
      jugador.recibirDanio(danioGranada);
    }
  }

  void dibujar() {
    if (detonada) {
      dibujarDestello();
      return;
    }

    if (sprite != null) {
      pushStyle();
      imageMode(CENTER);
      image(sprite, x, y, anchoHitbox, altoHitbox);
      popStyle();
    }

    if (mostrarHitboxes) {
      pushStyle();
      rectMode(CENTER);
      noFill();
      stroke(255, 170, 0);
      strokeWeight(2);
      rect(x, y, anchoHitbox, altoHitbox);
      popStyle();
    }
  }

  void dibujarDestello() {
    float progreso = constrain(
      (millis() - inicioDestello) / (float) duracionDestelloGranada,
      0,
      1
      );
    float opacidad = 190 * (1 - progreso);

    pushStyle();
    noStroke();
    fill(255, 130, 0, opacidad);
    ellipseMode(CENTER);
    ellipse(x, y, radioExplosion * 2, radioExplosion * 2);

    if (mostrarHitboxes) {
      noFill();
      stroke(255, 255, 0);
      strokeWeight(2);
      ellipse(x, y, radioExplosion * 2, radioExplosion * 2);
    }
    popStyle();
  }
}

void actualizarGranadasArrojadas() {
  for (int i = granadasArrojadas.size() - 1; i >= 0; i--) {
    Granada granada = granadasArrojadas.get(i);
    granada.actualizar();

    if (granada.activa) {
      granada.dibujar();
    } else {
      granadasArrojadas.remove(i);
    }
  }
}
