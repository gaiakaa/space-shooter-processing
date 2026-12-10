class UIButton {
  float x, y, w, h;
  String label;
  color baseColor, hoverColor;
  boolean isHovering = false;

  UIButton(String label, float x, float y, float w, float h) {
    this.label = label;
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
    this.baseColor = color(81, 29, 120, 200);
    this.hoverColor = color(55, 11, 89, 255);
  }

  void update() {
    isHovering = (mouseX > x - w / 2.0f && mouseX < x + w / 2.0f &&
                  mouseY > y - h / 2.0f && mouseY < y + h / 2.0f);
  }

  void render() {
    pushStyle();
    fill(isHovering ? hoverColor : baseColor);
    stroke(255);
    strokeWeight(2);
    rectMode(CENTER);
    rect(x, y, w, h, 10);

    fill(255);
    textAlign(CENTER, CENTER);
    textSize(54);
    text(label, x, y - 4);
    popStyle();
  }

  boolean isClicked() {
    return isHovering;
  }
}
