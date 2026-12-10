class Asteroid extends Entity {

  private float angle = 0.0f;
  private float rotationSpeed;
  private PImage sprite;

  Asteroid(PVector pos, PVector vel, PImage sprite) {
    super(pos.x, pos.y);
    this.radius = 25;
    this.vel = vel;
    this.sprite = sprite;
    this.rotationSpeed = random(-1.5f, 1.5f);
  }

  @Override
  void update(float dt) {
    pos.add(PVector.mult(vel, dt));
    angle += rotationSpeed * dt;
  }

  @Override
  void render() {
    pushMatrix();
    translate(pos.x, pos.y);
    rotate(angle);
    image(sprite, 0, 0, radius * 3, radius * 3);
    popMatrix();
  }

  boolean isOffscreen() {
    return (pos.x < -radius * 2 || pos.x > width + radius * 2 ||
            pos.y < -radius * 2 || pos.y > height + radius * 2);
  }
}
