/* REAPER remote control
 Transport buttons along the top, then 8 channels, each with
 pan left/right buttons, a volume fader and a solo button. */

import oscP5.*;
import netP5.*;

OscP5 oscP5;
NetAddress Reaper;

int numtracks = 8;
float[] vuL = new float[100];   // left level per track (slot 0 = master)
float[] vuR = new float[100];   // right level per track

TransportBtn[] transport = new TransportBtn[4];
Channel[] channels = new Channel[8];

void setup() {
  size(800, 520);
  frameRate(25);
  textAlign(CENTER, CENTER);
  textSize(24);

  oscP5 = new OscP5(this, 9000);                // listen for REAPER on 9000
  Reaper = new NetAddress("127.0.0.1", 8000);   // send to REAPER on 8000

  // transport buttons: the name is also the OSC address
  String[] names = {"play", "stop", "pause", "record"};
  for (int i = 0; i < transport.length; i++) {
    transport[i] = new TransportBtn(20 + i*60, 15, 50, names[i]);
  }

  // 8 channels, 100px apart
  for (int i = 0; i < channels.length; i++) {
    channels[i] = new Channel(i + 1, i*100);
  }

  // ask REAPER to report 8 tracks
  OscMessage m = new OscMessage("/device/track/count");
  m.add(numtracks);
  oscP5.send(m, Reaper);
}

void draw() {
  background(200);

  for (int i = 0; i < transport.length; i++) transport[i].draw();
  for (int i = 0; i < channels.length; i++) channels[i].draw();
}

// sends one float to REAPER at the given OSC address
void sendValue(String address, float v) {
  OscMessage m = new OscMessage(address);
  m.add(v);
  oscP5.send(m, Reaper);
}

void mousePressed() {
  for (int i = 0; i < transport.length; i++) {
    if (transport[i].isInside()) sendValue("/" + transport[i].name, 1.0);
  }

  for (int i = 0; i < channels.length; i++) {
    Channel c = channels[i];

    if (c.clickPan()) sendValue("/track/" + c.track + "/pan", c.panValue);
    if (c.fader.startDrag()) sendValue(c.fader.address, c.fader.value);
    if (c.solo.togglebtn()) sendValue("/track/" + c.track + "/solo", c.solo.btnon ? 1.0 : 0.0);
  }
}

// while dragging a fader, keep sending its new value
void mouseDragged() {
  for (int i = 0; i < channels.length; i++) {
    Fader f = channels[i].fader;
    if (f.dragging) {
      f.update();
      sendValue(f.address, f.value);
    }
  }
}

void mouseReleased() {
  for (int i = 0; i < channels.length; i++) {
    channels[i].fader.dragging = false;
  }
}

// called automatically whenever REAPER sends us a message
void oscEvent(OscMessage theOscMessage) {
  if (!theOscMessage.checkTypetag("f")) return;   // we only handle float values
  float value = theOscMessage.get(0).floatValue();

  // "/track/3/vu/L" becomes: "", "track", "3", "vu", "L"
  String[] parts = split(theOscMessage.addrPattern(), "/");

  // transport feedback: light up the matching button
  if (parts.length > 1) {
    for (int i = 0; i < transport.length; i++) {
      if (parts[1].equals(transport[i].name)) transport[i].active = (value > 0);
    }
  }

  // track messages
  if (parts.length > 3 && parts[1].equals("track")) {
    int t = int(parts[2]);

    if (parts[3].equals("vu") && parts.length > 4) {      // level meters
      if (t >= 0 && t < vuL.length) {
        if (parts[4].equals("L")) vuL[t] = value;
        else if (parts[4].equals("R")) vuR[t] = value;
      }
    }

    if (t >= 1 && t <= channels.length) {                 // changes made inside REAPER
      Channel c = channels[t-1];
      if (parts[3].equals("volume")) c.fader.setFromReaper(value);
      if (parts[3].equals("pan"))    c.panValue = value;
      if (parts[3].equals("solo"))   c.solo.btnon = (value > 0);
    }
  }

  // master level goes in slot 0
  if (parts.length > 3 && parts[1].equals("master") && parts[2].equals("vu")) {
    if (parts[3].equals("L")) vuL[0] = value;
    else if (parts[3].equals("R")) vuR[0] = value;
  }
}
