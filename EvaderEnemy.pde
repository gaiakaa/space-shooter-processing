class EvaderEnemy extends BaseShip {

  EnemyState currentState;
  PlayerShip target;

  float fleeSpeed = 135.0f;
  float wanderSpeed = 55.0f;
  float visionRadius = 260.0f;
  float visionAngle = PI / 2.0f;

  private float respawnTimer = 0.0f;
  private float angle = 0.0f;
  private float rotationSpeed = PI * 0.9f;

  EvaderEnemy(float x, float y, PlayerShip target) {
    super(x, y);
    this.target = target;
    this.currentState = EnemyState.WANDERING;
    this.radius = 14;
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

    if (canSeeTarget()) {
      currentState = EnemyState.FLEEING;
    } else {
      currentState = EnemyState.WANDERING;
    }

    switch (currentState) {
      case WANDERING:
        wander();
        break;
      case FLEEING:
        flee();
        break;
      case CHASING:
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

  void flee() {
    PVector awayDir = PVector.sub(pos, target.pos).normalize();
    vel = PVector.mult(awayDir, fleeSpeed);
  }

  void wander() {
    if (frameCount % 110 == 0) {
      vel = PVector.random2D().mult(wanderSpeed);
    }
  }

  void onHit() {
    this.isDead = true;
    this.respawnTimer = 5.0f;
  }

  @Override
  void render() {
    if (isDead) return;
    pushMatrix();
    translate(pos.x, pos.y);
    rotate(angle);
    image(imgEvaderShip, 0, 0, radius * 5, radius * 5);
    popMatrix();
  }
}
