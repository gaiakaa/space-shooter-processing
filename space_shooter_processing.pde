PlayerShip player;
ArrayList<Projectile> playerShots = new ArrayList<Projectile>();
ArrayList<Projectile> enemyShots = new ArrayList<Projectile>();
ArrayList<ChaserEnemy> chasers = new ArrayList<ChaserEnemy>();
ArrayList<EvaderEnemy> evaders = new ArrayList<EvaderEnemy>();
ArrayList<Asteroid> asteroids = new ArrayList<Asteroid>();
ArrayList<ShieldPowerUp> powerUps = new ArrayList<ShieldPowerUp>();

float lastFrameTime;
float asteroidSpawnTimer;
float powerUpSpawnTimer;
int lives = 3;
int score = 0;
float survivalTime = 0;
final float WIN_TIME_SECONDS = 180.0f;

// Sprites & Backgrounds
PImage imgShield;
PImage imgPlayerShip;
PImage imgChaserShip;
PImage imgEvaderShip;
PImage imgAsteroid1;
PImage imgAsteroid2;
PImage imgMenuBg;
PImage imgVictoryBg;
PImage imgDefeatBg;
PImage imgSpaceBg;
PImage imgHeart;
PImage imgStar;

// UI Buttons
UIButton btnPlay;
UIButton btnCredits;
UIButton btnExit;
UIButton btnBack;

enum GameState {
  MENU,
  PLAYING,
  CREDITS,
  VICTORY,
  DEFEAT
}

enum EnemyState {
  WANDERING,
  CHASING,
  FLEEING
}

enum ProjectileOwner {
  PLAYER,
  ENEMY
}

GameState currentState = GameState.MENU;

void setup() {
  fullScreen();
  imageMode(CENTER);

  imgStar = loadImage("estrela.png");
  imgShield = loadImage("bolha.png");
  imgAsteroid1 = loadImage("meteoro.png");
  imgAsteroid2 = loadImage("met2.png");
  imgChaserShip = loadImage("nave.png");
  imgEvaderShip = loadImage("nave2.png");
  imgPlayerShip = loadImage("naveprinc.png");
  imgMenuBg = loadImage("tela1.png");
  imgVictoryBg = loadImage("fim1.png");
  imgDefeatBg = loadImage("fim2.png");
  imgSpaceBg = loadImage("fundo.png");
  imgHeart = loadImage("coracao.png");

  float centerX = width / 2.0f;
  float btnWidth = 400;
  float btnHeight = 110;

  btnPlay = new UIButton("Play", centerX, height / 2.0f, btnWidth, btnHeight);
  btnCredits = new UIButton("Credits", centerX, height / 2.0f + 140, btnWidth, btnHeight);
  btnExit = new UIButton("Exit", centerX, height / 2.0f + 280, btnWidth, btnHeight);
  btnBack = new UIButton("Back", centerX, height - 100, btnWidth, btnHeight);

  lastFrameTime = millis();
  resetGame();
}

void draw() {
  float dt = (millis() - lastFrameTime) / 1000.0f;
  lastFrameTime = millis();

  switch (currentState) {
    case MENU:
      renderMenuScreen();
      break;
    case CREDITS:
      renderCreditsScreen();
      break;
    case PLAYING:
      background(0);
      updateGame(dt);
      renderGame();
      break;
    case VICTORY:
      renderVictoryScreen();
      break;
    case DEFEAT:
      renderDefeatScreen();
      break;
  }
}

void updateGame(float dt) {
  survivalTime += dt;
  asteroidSpawnTimer -= dt;
  powerUpSpawnTimer -= dt;

  if (lives <= 0) {
    currentState = GameState.DEFEAT;
    return;
  }

  if (survivalTime >= WIN_TIME_SECONDS) {
    currentState = GameState.VICTORY;
    return;
  }

  player.update(dt);

  for (int i = playerShots.size() - 1; i >= 0; i--) {
    Projectile p = playerShots.get(i);
    p.update(dt);
    if (p.isOffscreen() || p.isDead) {
      playerShots.remove(i);
    }
  }

  for (int i = enemyShots.size() - 1; i >= 0; i--) {
    Projectile p = enemyShots.get(i);
    p.update(dt);
    if (p.isOffscreen() || p.isDead) {
      enemyShots.remove(i);
    }
  }

  for (ChaserEnemy chaser : chasers) {
    chaser.update(dt);
  }

  for (EvaderEnemy evader : evaders) {
    evader.update(dt);
  }

  if (asteroidSpawnTimer <= 0) {
    spawnAsteroid();
    asteroidSpawnTimer = random(3.0f, 6.0f);
  }

  for (int i = asteroids.size() - 1; i >= 0; i--) {
    Asteroid a = asteroids.get(i);
    a.update(dt);
    if (a.isOffscreen() || a.isDead) {
      asteroids.remove(i);
    }
  }

  if (powerUpSpawnTimer <= 0) {
    powerUps.add(new ShieldPowerUp(random(100, width - 100), random(100, height - 100)));
    powerUpSpawnTimer = random(15.0f, 25.0f);
  }

  for (int i = powerUps.size() - 1; i >= 0; i--) {
    ShieldPowerUp pu = powerUps.get(i);
    pu.update(dt);
    if (pu.isDead) {
      powerUps.remove(i);
    }
  }

  checkCollisions();
}

void renderGame() {
  image(imgSpaceBg, width / 2.0f, height / 2.0f, width, height);

  for (ShieldPowerUp pu : powerUps) {
    pu.render();
  }
  for (Asteroid a : asteroids) {
    a.render();
  }
  for (Projectile p : playerShots) {
    p.render();
  }
  for (Projectile p : enemyShots) {
    p.render();
  }
  for (ChaserEnemy chaser : chasers) {
    chaser.render();
  }
  for (EvaderEnemy evader : evaders) {
    evader.render();
  }

  player.render();
  renderHUD();
}

void spawnAsteroid() {
  PVector pos;
  float asteroidRadius = 25;
  int edge = int(random(4));

  if (edge == 0) {
    pos = new PVector(random(width), -asteroidRadius);
  } else if (edge == 1) {
    pos = new PVector(width + asteroidRadius, random(height));
  } else if (edge == 2) {
    pos = new PVector(random(width), height + asteroidRadius);
  } else {
    pos = new PVector(-asteroidRadius, random(height));
  }

  PVector target = new PVector(random(width), random(height));
  PVector vel = PVector.sub(target, pos);
  vel.normalize();
  vel.mult(random(40, 90));

  PImage sprite = (random(1) > 0.5f) ? imgAsteroid1 : imgAsteroid2;
  asteroids.add(new Asteroid(pos, vel, sprite));
}

PVector getSafeSpawnPosition(float minDistanceFromPlayer) {
  PVector spawnPos = new PVector(random(width), random(height));
  int attempts = 0;
  while (player != null && dist(spawnPos.x, spawnPos.y, player.pos.x, player.pos.y) < minDistanceFromPlayer && attempts < 20) {
    spawnPos.set(random(width), random(height));
    attempts++;
  }
  return spawnPos;
}

void checkCollisions() {
  // Player projectiles vs Enemies & Asteroids
  for (Projectile shot : playerShots) {
    if (shot.isDead) continue;

    for (ChaserEnemy chaser : chasers) {
      if (!chaser.isDead && dist(shot.pos.x, shot.pos.y, chaser.pos.x, chaser.pos.y) < shot.radius + chaser.radius) {
        chaser.onHit();
        shot.isDead = true;
        score += 100;
        break;
      }
    }

    if (shot.isDead) continue;

    for (EvaderEnemy evader : evaders) {
      if (!evader.isDead && dist(shot.pos.x, shot.pos.y, evader.pos.x, evader.pos.y) < shot.radius + evader.radius) {
        evader.onHit();
        shot.isDead = true;
        score += 150;
        break;
      }
    }

    if (shot.isDead) continue;

    for (Asteroid a : asteroids) {
      if (!a.isDead && dist(shot.pos.x, shot.pos.y, a.pos.x, a.pos.y) < shot.radius + a.radius) {
        a.isDead = true;
        shot.isDead = true;
        score += 25;
        break;
      }
    }
  }

  // Hazards vs Player
  boolean playerHit = false;

  for (Projectile enemyShot : enemyShots) {
    if (!enemyShot.isDead && dist(enemyShot.pos.x, enemyShot.pos.y, player.pos.x, player.pos.y) < enemyShot.radius + player.radius) {
      enemyShot.isDead = true;
      playerHit = true;
    }
  }

  for (ChaserEnemy chaser : chasers) {
    if (!chaser.isDead && dist(player.pos.x, player.pos.y, chaser.pos.x, chaser.pos.y) < player.radius + chaser.radius) {
      chaser.onHit();
      playerHit = true;
    }
  }

  for (Asteroid a : asteroids) {
    if (!a.isDead && dist(player.pos.x, player.pos.y, a.pos.x, a.pos.y) < player.radius + a.radius) {
      a.isDead = true;
      playerHit = true;
    }
  }

  if (playerHit && !player.hasShield()) {
    player.onHit();
    player.activateShield(3.0f); // Invulnerability grace shield after respawn
  }

  // Shield Power-Ups vs Player
  for (ShieldPowerUp pu : powerUps) {
    if (!pu.isDead && dist(player.pos.x, player.pos.y, pu.pos.x, pu.pos.y) < player.radius + pu.radius) {
      player.activateShield(6.0f);
      pu.isDead = true;
      score += 50;
    }
  }
}

void keyPressed() {
  if (key == CODED) {
    if (keyCode == LEFT) {
      player.setRotation(-1);
    } else if (keyCode == RIGHT) {
      player.setRotation(1);
    }
  } else if (key == ' ' && currentState == GameState.PLAYING) {
    playerShots.add(player.shoot());
  }
}

void keyReleased() {
  if (key == CODED && (keyCode == RIGHT || keyCode == LEFT)) {
    player.setRotation(0);
  }
}

void mousePressed() {
  switch (currentState) {
    case MENU:
      if (btnPlay.isClicked()) {
        resetGame();
        currentState = GameState.PLAYING;
      } else if (btnCredits.isClicked()) {
        currentState = GameState.CREDITS;
      } else if (btnExit.isClicked()) {
        exit();
      }
      break;

    case CREDITS:
      if (btnBack.isClicked()) {
        currentState = GameState.MENU;
      }
      break;

    case PLAYING:
      if (mouseButton == LEFT) {
        playerShots.add(player.shoot());
      }
      break;

    case VICTORY:
    case DEFEAT:
      if (btnBack.isClicked()) {
        currentState = GameState.MENU;
      }
      break;
  }
}
