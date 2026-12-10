// A transport button (play, stop, pause, record) with a coloured icon
class TransportBtn {
  float x, y, size;
  String name;       // "play", "stop", "pause" or "record"; also the OSC address
  boolean active;    // true while REAPER reports it as on

  TransportBtn(float _x, float _y, float _size, String _name) {
    x = _x;
    y = _y;
    size = _size;
    name = _name;
    active = false;
  }

  void draw() {
    pushStyle();                         // so the icon colours don't leak into other drawing

    stroke(0);
    strokeWeight(3);
    if (active) fill(150);               // lit up while REAPER says it's on
    else fill(90);
    rect(x, y, size, size);

    float cx = x + size/2;
    float cy = y + size/2;
    float k = size / 40.0;               // icons scale with the button size
    noStroke();

    if (name.equals("play")) {
      fill(80, 200, 80);
      triangle(cx-8*k, cy-12*k, cx-8*k, cy+12*k, cx+12*k, cy);
    } else if (name.equals("stop")) {
      fill(230);
      rect(cx-10*k, cy-10*k, 20*k, 20*k);
    } else if (name.equals("pause")) {
      fill(230);
      rect(cx-11*k, cy-11*k, 7*k, 22*k);
      rect(cx+4*k, cy-11*k, 7*k, 22*k);
    } else if (name.equals("record")) {
      fill(220, 50, 50);
      ellipse(cx, cy, 24*k, 24*k);
    }

    popStyle();
  }

  boolean isInside() {
    return mouseX > x && mouseX < x+size && mouseY > y && mouseY < y+size;
  }
}
