class ChaserEnemy extends BaseShip {

  EnemyState currentState;
  PlayerShip target;

  float chaseSpeed = 85.0f;
  float wanderSpeed = 45.0f;
  float visionRadius = 300.0f;
  float visionAngle = PI / 3.0f;

  private float respawnTimer = 0.0f;
  private float shootCooldownTimer = 0.0f;
  private final float SHOOT_COOLDOWN = 2.0f;
  private float angle = 0.0f;
  private float rotationSpeed = PI * 0.8f;

  ChaserEnemy(float x, float y, PlayerShip target) {
    super(x, y);
    this.target = target;
    this.currentState = EnemyState.WANDERING;
    this.radius = 20;
    this.vel = PVector.random2D().mult(wanderSpeed);
  }

  @Override
  void update(float dt) {
    if (isDead) {
      respawnTimer -= dt;
      if (respawnTimer <= 0) {
        isDead = false;
        pos = getSafeSpawnPosition(250);
        currentState = EnemyState.WANDERING;
      }
      return;
    }

    shootCooldownTimer -= dt;

    if (canSeeTarget()) {
      currentState = EnemyState.CHASING;
    } else {
      currentState = EnemyState.WANDERING;
    }

    switch (currentState) {
      case WANDERING:
        wander();
        break;
      case CHASING:
        chase();
        if (shootCooldownTimer <= 0) {
          enemyShots.add(shoot());
          shootCooldownTimer = SHOOT_COOLDOWN;
        }
        break;
      case FLEEING:
        break;
    }

    smoothRotate(dt);
    super.update(dt);
  }

  void smoothRotate(float dt) {
    if (vel.mag() > 0) {
      float targetAngle = vel.heading();
      float angleDiff = targetAngle - angle;

      while (angleDiff > PI) angleDiff -= TWO_PI;
      while (angleDiff < -PI) angleDiff += TWO_PI;

      float maxTurn = rotationSpeed * dt;
      angle += constrain(angleDiff, -maxTurn, maxTurn);
    }
  }

  boolean canSeeTarget() {
    PVector toTarget = PVector.sub(target.pos, pos);
    if (toTarget.mag() > visionRadius) return false;
    if (vel.mag() == 0) return false;

    float angleToTarget = PVector.angleBetween(vel.copy().normalize(), toTarget);
    return angleToTarget < (visionAngle / 2.0f);
  }

  void chase() {
    PVector direction = PVector.sub(target.pos, pos).normalize();
    vel = PVector.mult(direction, chaseSpeed);
  }

  void wander() {
    if (frameCount % 120 == 0) {
      vel = PVector.random2D().mult(wanderSpeed);
    }
  }

  void onHit() {
    this.isDead = true;
    this.respawnTimer = 5.0f;
  }

  Projectile shoot() {
    PVector aimDir = PVector.sub(target.pos, pos).normalize();
    PVector spawnPos = PVector.add(pos, PVector.mult(aimDir, radius + 8));
    return new Projectile(spawnPos, aimDir, ProjectileOwner.ENEMY);
  }

  @Override
  void render() {
    if (isDead) return;
    pushMatrix();
    translate(pos.x, pos.y);
    rotate(angle);
    image(imgChaserShip, 0, 0, radius * 5, radius * 5);
    popMatrix();
  }
}
