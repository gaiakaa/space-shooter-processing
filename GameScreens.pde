void resetGame() {
  playerShots.clear();
  enemyShots.clear();
  chasers.clear();
  evaders.clear();
  asteroids.clear();
  powerUps.clear();

  lives = 3;
  score = 0;
  survivalTime = 0;

  player = new PlayerShip(width / 2.0f, height / 2.0f);

  for (int i = 0; i < 3; i++) {
    PVector pos = getSafeSpawnPosition(250);
    chasers.add(new ChaserEnemy(pos.x, pos.y, player));
  }

  for (int i = 0; i < 4; i++) {
    PVector pos = getSafeSpawnPosition(250);
    evaders.add(new EvaderEnemy(pos.x, pos.y, player));
  }

  asteroidSpawnTimer = 3.0f;
  powerUpSpawnTimer = 10.0f;
}

void renderMenuScreen() {
  image(imgMenuBg, width / 2.0f, height / 2.0f, width, height);

  pushStyle();
  textAlign(CENTER, CENTER);
  fill(200, 200, 255);
  textSize(96);
  text("Space Shooter", width / 2.0f, height / 4.0f);
  popStyle();

  btnPlay.update();
  btnCredits.update();
  btnExit.update();

  btnPlay.render();
  btnCredits.render();
  btnExit.render();
}

void renderCreditsScreen() {
  image(imgMenuBg, width / 2.0f, height / 2.0f, width, height);

  pushStyle();
  textAlign(CENTER, CENTER);
  fill(200, 200, 255);
  textSize(96);
  text("Credits", width / 2.0f, height / 4.0f);

  fill(255);
  textSize(48);
  text("Giovana Mocelin\n\nLara Foggiatto", width / 2.0f, height / 2.0f);
  popStyle();

  btnBack.update();
  btnBack.render();
}

void renderVictoryScreen() {
  image(imgVictoryBg, width / 2.0f, height / 2.0f, width, height);

  pushStyle();
  textAlign(CENTER, CENTER);
  fill(212, 204, 133);
  textSize(88);
  text("VICTORY!", width / 2.0f, height / 7.0f);

  fill(219, 210, 123);
  textSize(46);
  text("You survived for 3 minutes!", width / 2.0f, height * 0.72f);
  text("Final Score: " + score, width / 2.0f, height * 0.79f);
  popStyle();

  btnBack.update();
  btnBack.render();
}

void renderDefeatScreen() {
  image(imgDefeatBg, width / 2.0f, height / 2.0f, width, height);

  pushStyle();
  textAlign(CENTER, CENTER);
  fill(212, 204, 133);
  textSize(88);
  text("GAME OVER", width / 2.0f, height / 7.0f);

  fill(219, 210, 123);
  textSize(46);
  text("Your ship was destroyed.", width / 2.0f, height * 0.72f);
  text("Final Score: " + score, width / 2.0f, height * 0.79f);
  popStyle();

  btnBack.update();
  btnBack.render();
}

void renderHUD() {
  pushStyle();

  float heartSize = 90;
  float spacing = -5;

  for (int i = 0; i < lives; i++) {
    image(imgHeart, 55 + (i * (heartSize + spacing)), 55, heartSize, heartSize);
  }

  textSize(34);
  fill(210, 200, 230);
  textAlign(LEFT, TOP);
  text("Score: " + score, 25, 115);

  int minutes = floor(survivalTime / 60);
  int seconds = floor(survivalTime % 60);
  String formattedTime = nf(minutes, 2) + ":" + nf(seconds, 2);

  textAlign(RIGHT, TOP);
  text("Time: " + formattedTime, width - 25, 25);

  popStyle();
}
