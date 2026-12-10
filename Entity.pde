abstract class Entity {
  PVector pos;
  PVector vel;
  float radius;
  boolean isDead = false;

  Entity(float x, float y) {
    this.pos = new PVector(x, y);
    this.vel = new PVector(random(-30, 30), random(-30, 30));
  }

  abstract void update(float dt);
  abstract void render();
}

abstract class BaseShip extends Entity {

  BaseShip(float x, float y) {
    super(x, y);
  }

  @Override
  void update(float dt) {
    pos.add(PVector.mult(vel, dt));
    wrapAroundEdges();
  }

  void wrapAroundEdges() {
    if (pos.x > width + radius) {
      pos.x = -radius;
    } else if (pos.x < -radius) {
      pos.x = width + radius;
    }

    if (pos.y > height + radius) {
      pos.y = -radius;
    } else if (pos.y < -radius) {
      pos.y = height + radius;
    }
  }
}
