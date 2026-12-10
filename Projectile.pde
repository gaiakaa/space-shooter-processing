class Projectile extends Entity {

  ProjectileOwner owner;
  private PVector dir;
  private float speed = 380.0f;

  Projectile(PVector pos, PVector dir, ProjectileOwner owner) {
    super(pos.x, pos.y);
    this.dir = dir.copy().normalize();
    this.radius = 5;
    this.owner = owner;
  }

  @Override
  void update(float dt) {
    pos.add(PVector.mult(dir, speed * dt));
  }

  @Override
  void render() {
    pushStyle();
    pushMatrix();
    translate(pos.x, pos.y);
    noStroke();
    if (owner == ProjectileOwner.PLAYER) {
      fill(255, 240, 90);
    } else {
      fill(255, 90, 50);
    }
    circle(0, 0, radius * 2);
    popMatrix();
    popStyle();
  }

  boolean isOffscreen() {
    return pos.x < 0 || pos.x > width || pos.y < 0 || pos.y > height;
  }
}
