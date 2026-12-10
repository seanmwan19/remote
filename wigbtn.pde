// Solo button: grey/white, with brightness following the track's level
class wigBtn {
  int x, y, size;
  boolean btnon;   // true while soloed

  wigBtn(int _x, int _y, int _size) {
    x = _x;
    y = _y;
    size = _size;
    btnon = false;
  }

  void draw(float level) {
    level = constrain(level, 0, 1);

    float shade;
    if (btnon) shade = lerp(220, 255, level);   // soloed: white
    else       shade = lerp(110, 170, level);   // not soloed: grey

    stroke(0);
    strokeWeight(3);
    fill(shade);
    rect(x, y, size, size);

    fill(0);
    text("S", x + size/2, y + size/2 - 2);
  }

  // if the mouse is over this button, flip its state and return true
  boolean togglebtn() {
    if (mouseX > x && mouseX < x+size && mouseY > y && mouseY < y+size) {
      btnon = !btnon;
      return true;
    }
    return false;
  }
}
