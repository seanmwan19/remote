class Fader {
  float x, y, w, h;
  float value;
  String address;
  boolean dragging = false;

  Fader(float _x, float _y, float _w, float _h, String _address, float _start) {
    x = _x;
    y = _y;
    w = _w;
    h = _h;
    address = _address;
    value = _start;
  }

  void draw() {
    stroke(0);
    strokeWeight(3);
    noFill();
    rect(x, y, w, h);

    float ky = y + (1 - value) * (h - w);
    fill(255);
    if (dragging) strokeWeight(7);
    rect(x, ky, w, w);
  }

  boolean isInside() {
    return mouseX > x-10 && mouseX < x+w+10 && mouseY > y && mouseY < y+h;
  }

  boolean startDrag() {
    if (isInside()) {
      dragging = true;
      update();
      return true;
    }
    return false;
  }

  void update() {
    value = constrain(1 - (mouseY - y - w/2) / (h - w), 0, 1);
  }

  void setFromReaper(float v) {
    if (!dragging) value = constrain(v, 0, 1);
  }
}
