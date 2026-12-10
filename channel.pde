// One mixer channel: track number, pan L/R buttons, fader, solo button
class Channel {
  int track;
  float x;
  Fader fader;
  wigBtn solo;
  float panValue = 0.5;   // 0 = fully left, 1 = fully right, 0.5 = centre (off)

  Channel(int _track, float _x) {
    track = _track;
    x = _x;
    fader = new Fader(x+30, 200, 40, 220, "/track/" + track + "/volume", 0.7);
    solo = new wigBtn(int(x)+25, 435, 50);   // directly under the fader
  }

  void draw() {
    float level = max(vuL[track], vuR[track]);

    fill(0);
    text(track, x+50, 120);                   // just the number

    drawPanBtn(x+8, "L", panValue < 0.25);
    drawPanBtn(x+52, "R", panValue > 0.75);

    fader.draw();
    solo.draw(level);
  }

  void drawPanBtn(float bx, String label, boolean on) {
    stroke(0);
    if (on) {
      fill(255);                             // selected = white
      strokeWeight(7);
    } else {
      noFill();                              // not selected = empty outline
      strokeWeight(3);
    }
    rect(bx, 140, 40, 40);

    fill(0);                                 // text needs a fill, so black
    text(label, bx+20, 158);
  }

  boolean over(float bx, float by, float bs) {
    return mouseX > bx && mouseX < bx+bs && mouseY > by && mouseY < by+bs;
  }

  // clicking a pan button selects it; clicking it again switches it off (centre)
  boolean clickPan() {
    if (over(x+8, 140, 40)) {
      if (panValue < 0.25) panValue = 0.5;   // already left: turn off
      else panValue = 0;                     // otherwise: pan fully left
      return true;
    }
    if (over(x+52, 140, 40)) {
      if (panValue > 0.75) panValue = 0.5;   // already right: turn off
      else panValue = 1;                     // otherwise: pan fully right
      return true;
    }
    return false;
  }
}
