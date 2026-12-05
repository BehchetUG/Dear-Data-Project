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

void drawPetal(int minutes, float petalAngle, color petalColour){
  float petalSize = map(minutes,20,240,22,58);
  
  pushMatrix();
  rotate(petalAngle);
  
  fill(petalColour);
  noStroke();
  ellipse(0, -petalSize/2, 19, petalSize);
  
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
