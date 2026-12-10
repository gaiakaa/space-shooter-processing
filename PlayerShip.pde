class PlayerShip extends BaseShip {

  private PVector dir = new PVector(1, 0);
  private float moveSpeed = 140.0f;
  private int rotationDir = 0;
  private float angle = 0.0f;
  private boolean shieldActive = false;
  private float shieldTimer = 0.0f;

  PlayerShip(float x, float y) {
    super(x, y);
    this.radius = 20;
  }

  @Override
  void update(float dt) {
    if (shieldActive) {
      shieldTimer -= dt;
      if (shieldTimer <= 0) {
        shieldActive = false;
      }
    }

    float deltaAngle = rotationDir * (PI / 1.5f) * dt;
    dir.rotate(deltaAngle);
    angle += deltaAngle;
    vel = PVector.mult(dir, moveSpeed);

    super.update(dt);
  }

  @Override
  void render() {
    pushMatrix();
    translate(pos.x, pos.y);
    rotate(angle);

    if (shieldActive) {
      image(imgShield, -10, 0, radius * 8, radius * 8);
    }

    image(imgPlayerShip, 0, 0, radius * 4, radius * 4);
    popMatrix();
  }

  void setRotation(int rotationDir) {
    this.rotationDir = rotationDir;
  }

  Projectile shoot() {
    PVector spawnPos = PVector.add(pos, PVector.mult(dir, 35));
    return new Projectile(spawnPos, dir, ProjectileOwner.PLAYER);
  }

  void onHit() {
    if (shieldActive) return;
    lives--;
    pos.set(width / 2.0f, height / 2.0f);
  }

  void activateShield(float duration) {
    this.shieldActive = true;
    this.shieldTimer = duration;
  }

  boolean hasShield() {
    return shieldActive;
  }
}
