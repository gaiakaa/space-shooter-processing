class ShieldPowerUp extends Entity {

  private float lifetime = 10.0f;

  ShieldPowerUp(float x, float y) {
    super(x, y);
    this.radius = 25;
  }

  @Override
  void update(float dt) {
    lifetime -= dt;
    if (lifetime <= 0) {
      this.isDead = true;
    }
  }

  @Override
  void render() {
    pushMatrix();
    translate(pos.x, pos.y);
    float pulse = 1.0f + 0.1f * sin(millis() * 0.008f);
    scale(0.35f * pulse);
    image(imgStar, 0, 0, radius * 6, radius * 6);
    popMatrix();
  }
}
