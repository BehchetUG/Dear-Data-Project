class Flower {
  int day;
  float speed;
  float angle;
  int [] mins;
  float cx, cy;
  int total;

  Flower(int day, float cx, float cy, int[] mins) {
    this.day = day;
    this.cx = cx;
    this.cy = cy;
    this.mins = mins;
    this.total = 0;

    total = mins[0] + mins[1] + mins[2] + mins[3] + mins[4];

    angle = random(TWO_PI);
  }

  void setSpeed() { // Sets the speed of the flower rotation depending on daily time

    speed = map(total, 260, 770, MIN_Speed, MAX_Speed);
  }

  void update() {
    angle += speed;
  }

  // Displaying the app petals

  void display() {
    pushMatrix();
    translate(cx, cy);
    rotate(angle);

    // Spotify petal

    drawPetal(mins[0], 0, 0);

    // Instagram petal

    drawPetal(mins[1], TWO_PI/5, 1);

    // TikTok petal

    drawPetal(mins[2], TWO_PI*2/5, 2);

    // YouTube petal

    drawPetal(mins[3], TWO_PI*3/5, 3);

    // WhatsApp petal

    drawPetal(mins[4], TWO_PI*4/5, 4);

    // Middle of flower

    fill(255);
    noStroke();
    circle(0, 0, 18);

    popMatrix();

    // Show individual app timings when mouse is hovering over

    if (isHovered()) {
      pushStyle();

      textSize(14);
      textAlign(CENTER, CENTER);
      fill(0);
      // Spotify
      float a0 = angle;
      float x0 = cx + sin(a0) * 85;
      float y0 = cy - cos(a0) * 85;
      text(mins[0] + "m", x0, y0);

      // Instagram
      float a1 = angle + TWO_PI/5;
      float x1 = cx + sin(a1) * 85;
      float y1 = cy - cos(a1) * 85;
      text(mins[1] + "m", x1, y1);

      // TikTok
      float a2 = angle + TWO_PI*2/5;
      float x2 = cx + sin(a2) * 85;
      float y2 = cy - cos(a2) * 85;
      text(mins[2] + "m", x2, y2);

      // YouTube
      float a3 = angle + TWO_PI*3/5;
      float x3 = cx + sin(a3) * 85;
      float y3 = cy - cos(a3) * 85;
      text(mins[3] + "m", x3, y3);

      // WhatsApp
      float a4 = angle + TWO_PI*4/5;
      float x4 = cx + sin(a4) * 85;
      float y4 = cy - cos(a4) * 85;
      text(mins[4] + "m", x4, y4);

      popStyle();
    }

    // Daily total under flower

    fill(0);
    textAlign(CENTER);
    textSize(14);
    text(formatTime(total), cx, cy + 105);
  }

  // draw the petal

  void drawPetal(int minutes, float petalAngle, int app) {
    float petalSize = map(minutes, 20, 240, 22, 52);

    pushMatrix();
    rotate(petalAngle);
    translate(0, -48);
    scale(petalSize/50);

    // Spotify
    if (app == 0) {
      noStroke();
      fill(27, 242, 50);
      circle(0, 0, 50);

      fill(255);
      rect(-15, -10, 30, 4, 50);
      rect(-14, 0, 28, 4, 50);
      rect(-13, 10, 26, 4, 50);
    }

    // Instagram
    if (app == 1) {
      fill(230, 30, 245);
      noStroke();
      rect(-22.5, -22.5, 45, 45, 10);

      noFill();
      stroke(255);
      strokeWeight(2);
      rect(-16, -16, 32, 32, 7);
      circle(0, 0, 17);

      noStroke();
      fill(255);
      circle(11, -11, 5);
    }

    // TikTok
    if (app == 2) {
      noStroke();
      fill(0);
      circle(0, 0, 50);

      fill(255, 0, 0);
      circle(-4, 9, 12);
      rect(1, -12, 5, 25, 3);
      rect(1, -12, 19, 5, 3);

      fill(255);
      circle(-6, 6, 12);
      rect(-1, -15, 5, 26, 3);
      rect(-1, -15, 19, 5, 3);
    }

    // YouTube
    if (app == 3) {
      noStroke();
      fill(255, 0, 0);
      rect(-22.5, -22.5, 45, 45, 10);

      fill(255);
      triangle(-5.5, -11, -5.5, 12, 11.5, 0);
    }

    // WhatsApp
    if (app == 4) {
      fill(37, 210, 101);
      noStroke();
      circle(0, 0, 50);

      noFill();
      stroke(255);
      strokeWeight(5);
      arc(0, 0, 25, 25, radians(45), radians(225));
    }

    popMatrix();
  }

  boolean isHovered() {
    return dist(mouseX, mouseY, cx, cy) < 65;
  }

  String formatTime(int totalMinutes) {
    int hours = totalMinutes / 60;
    int mins = totalMinutes % 60;

    if (hours > 0) {
      return hours + "h " + mins + "m";
    } else {
      return mins + "m";
    }
  }
}
