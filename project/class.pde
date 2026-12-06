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
 
 void setSpeed() {
   
   speed = map(total, 260, 770, MIN_Speed, MAX_Speed);
 }
 
 void update() {
   angle += speed;
 }

void display(){
  pushMatrix();
  translate(cx,cy);
  rotate(angle);
  
  // Spotify petal
  
  drawPetal(mins[0], 0, appColours[0]);
  
  // Instagram petal
  
  drawPetal(mins[1], TWO_PI/5, appColours[1]);

  // TikTok petal
  
  drawPetal(mins[2], TWO_PI*2/5, appColours[2]);

  // YouTube petal
  
  drawPetal(mins[3], TWO_PI*3/5, appColours[3]);

  // WhatsApp petal
  
  drawPetal(mins[4], TWO_PI*4/5, appColours[4]);
  
  // Middle of flower
  
  fill(255);
  noStroke();
  circle(0,0,18);
  
  popMatrix();
  
  // Daily total under flower
  
  fill(0);
  textAlign(CENTER);
  textSize(14);
  text(formatTime(total), cx,cy + 75);
}

// draw the petal

void drawPetal(int minutes, float petalAngle, color petalColour) {
  float petalSize = map(minutes, 20, 240, 25, 65);

  pushMatrix();
  rotate(petalAngle);
  translate(0, -48);
  scale(petalSize / 50);

  // Spotify
  if (petalColour == appColours[0]) {
    fill(27, 242, 50);
    stroke(0, 100);
    strokeWeight(1);
    circle(0, 0, 50);

    noFill();
    stroke(255);
    strokeWeight(3);
    arc(0, -5, 30, 15, radians(200), radians(335));
    arc(0, 1, 25, 13, radians(200), radians(335));
    arc(0, 7, 19, 10, radians(200), radians(335));
  }

  // Instagram
  else if (petalColour == appColours[1]) {
    fill(230, 30, 245);
    stroke(0, 100);
    strokeWeight(1);
    rect(-22, -22, 44, 44, 10);

    noFill();
    stroke(255);
    strokeWeight(3);
    rect(-15, -15, 30, 30, 6);
    circle(0, 0, 17);

    noStroke();
    fill(255);
    circle(10, -10, 5);
  }

  // TikTok
  else if (petalColour == appColours[2]) {
    fill(0);
    stroke(0, 100);
    strokeWeight(1);
    circle(0, 0, 50);

    // Red shadow
    fill(255, 0, 0);
    circle(-7, 9, 13);
    rect(-1, -15, 6, 28, 3);
    rect(-1, -15, 19, 6, 3);

    // White note
    fill(255);
    circle(-10, 5, 13);
    rect(-4, -19, 6, 28, 3);
    rect(-4, -19, 19, 6, 3);
  }

  // YouTube
  else if (petalColour == appColours[3]) {
    fill(255, 0, 0);
    stroke(0, 100);
    strokeWeight(1);
    rect(-24, -19, 48, 38, 10);

    noStroke();
    fill(255);
    triangle(-7, -12, -7, 12, 13, 0);
  }

  // WhatsApp
  else if (petalColour == appColours[4]) {
    fill(37, 210, 101);
    stroke(0, 100);
    strokeWeight(1);
    circle(0, 0, 48);

    noFill();
    stroke(255);
    strokeWeight(4);
    arc(0, 0, 25, 25, radians(45), radians(225));

    line(-10, 9, -6, 12);
    line(6, -9, 10, -5);
  }

  popMatrix();
}


  
 boolean isHovered() {
   return dist(mouseX, mouseY, cx, cy) < 65;
 }
 
 String formatTime(int totalMinutes){
   int hours = totalMinutes / 60;
   int mins = totalMinutes % 60;
   
   if (hours > 0) {
     return hours + 'h' + mins + "m";
   } else{
     return mins + "m";
   }
 }
}
