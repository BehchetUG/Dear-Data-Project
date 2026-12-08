float x = 1050;
float y = 120;
float MAX_Speed = 0.05;
float MIN_Speed = 0.04;

String[] appNames = {"Spotify", "Instagram", "Tiktok", "YouTube", "Whatsapp"};

float[] keyY = {220, 320, 420, 520, 620};

int[][] minutes = {

  // Week 1
  {90, 30, 100, 100, 20},
  {75, 40, 105, 85, 25},
  {100, 60, 120, 150, 40},
  {120, 60, 95, 90, 25},
  {130, 60, 110, 160, 40},
  {125, 80, 150, 190, 45},
  {150, 95, 175, 220, 50},

  // Week 2
  {65, 25, 70, 80, 20},
  {75, 35, 85, 90, 25},
  {90, 50, 100, 120, 30},
  {120, 70, 130, 160, 40},
  {105, 55, 110, 135, 35},
  {130, 75, 150, 180, 45},
  {150, 95, 180, 210, 55},

  // Week 3
  {80, 35, 85, 105, 25},
  {95, 45, 105, 125, 30},
  {140, 80, 160, 200, 50},
  {170, 100, 200, 240, 60},
  {105, 55, 115, 140, 35},
  {155, 90, 180, 220, 55},
  {125, 65, 145, 180, 45}
};

color[] appColours = {
  color(27, 242, 50),
  color(230, 30, 245),
  color(0),
  color(255, 0, 0),
  color(37, 210, 101)
};

Flower[] flowers;

// Flowers for Week 1

Flower monday1;
Flower tuesday1;
Flower wednesday1;
Flower thursday1;
Flower friday1;
Flower saturday1;
Flower sunday1;

// Flowers for Week 2

Flower monday2;
Flower tuesday2;
Flower wednesday2;
Flower thursday2;
Flower friday2;
Flower saturday2;
Flower sunday2;


// Flowers for Week 3

Flower monday3;
Flower tuesday3;
Flower wednesday3;
Flower thursday3;
Flower friday3;
Flower saturday3;
Flower sunday3;

void setup()

{

  size(1500, 1000);
  textSize(18);

  flowers = new Flower[minutes.length];

  // Week 1 drawing of flowers

  monday1 = new Flower(0, 100, 270, minutes[0]);
  tuesday1 = new Flower(1, 260, 270, minutes[1]);
  wednesday1 = new Flower(2, 420, 270, minutes[2]);
  thursday1 = new Flower(3, 580, 270, minutes[3]);
  friday1 = new Flower(4, 740, 270, minutes[4]);
  saturday1 = new Flower(5, 900, 270, minutes[5]);
  sunday1 = new Flower(6, 1060, 270, minutes[6]);

  // Week 2 drawing of flowers

  monday2 = new Flower(0, 100, 530, minutes[7]);
  tuesday2 = new Flower(1, 260, 530, minutes[8]);
  wednesday2 = new Flower(2, 420, 530, minutes[9]);
  thursday2 = new Flower(3, 580, 530, minutes[10]);
  friday2 = new Flower(4, 740, 530, minutes[11]);
  saturday2 = new Flower(5, 900, 530, minutes[12]);
  sunday2 = new Flower(6, 1060, 530, minutes[13]);

  // Week 3 drawing of flowers

  monday3 = new Flower(0, 100, 800, minutes[14]);
  tuesday3 = new Flower(1, 260, 800, minutes[15]);
  wednesday3 = new Flower(2, 420, 800, minutes[16]);
  thursday3 = new Flower(3, 580, 800, minutes[17]);
  friday3 = new Flower(4, 740, 800, minutes[18]);
  saturday3 = new Flower(5, 900, 800, minutes[19]);
  sunday3 = new Flower(6, 1060, 800, minutes[20]);

  // Week 1 setting flower speeds

  monday1.setSpeed();
  tuesday1.setSpeed();
  wednesday1.setSpeed();
  thursday1.setSpeed();
  friday1.setSpeed();
  saturday1.setSpeed();
  sunday1.setSpeed();

  // Week 2 setting flower speeds

  monday2.setSpeed();
  tuesday2.setSpeed();
  wednesday2.setSpeed();
  thursday2.setSpeed();
  friday2.setSpeed();
  saturday2.setSpeed();
  sunday2.setSpeed();

  // Week 3 setting flower speeds

  monday3.setSpeed();
  tuesday3.setSpeed();
  wednesday3.setSpeed();
  thursday3.setSpeed();
  friday3.setSpeed();
  saturday3.setSpeed();
  sunday3.setSpeed();
}

void draw()

{
  background(255, 183, 238);
  pushStyle();
  textSize(30);
  textAlign(LEFT);
  text("Title: My screen time over three weeks. Using 100+ data points.", 50, 40);
  textSize(20);
  text("Each flower represents one day. Each petal represents an app", 50, 75);
  drawKey();
  popStyle();

  // Week 1 day and flower display

  fill(0);
  textSize(20);
  text("Week 1", 50, 140);
  textSize(15);
  textAlign(CENTER);
  text("Monday", 100, 170);
  text("Tuesday", 260, 170);
  text("Wednesday", 420, 170);
  text("Thursday", 580, 170);
  text("Friday", 740, 170);
  text("Saturday", 900, 170);
  text("Sunday", 1060, 170);

  monday1.update();
  monday1.display();
  tuesday1.update();
  tuesday1.display();
  wednesday1.update();
  wednesday1.display();
  thursday1.update();
  thursday1.display();
  friday1.update();
  friday1.display();
  saturday1.update();
  saturday1.display();
  sunday1.update();
  sunday1.display();

  // Week 2 day and flower display

  fill(0);
  textSize(20);
  text("Week 2", 50, 405);
  textSize(15);
  textAlign(CENTER);
  text("Monday", 100, 435);
  text("Tuesday", 260, 435);
  text("Wednesday", 420, 435);
  text("Thursday", 580, 435);
  text("Friday", 740, 435);
  text("Saturday", 900, 435);
  text("Sunday", 1060, 435);

  monday2.update();
  monday2.display();
  tuesday2.update();
  tuesday2.display();
  wednesday2.update();
  wednesday2.display();
  thursday2.update();
  thursday2.display();
  friday2.update();
  friday2.display();
  saturday2.update();
  saturday2.display();
  sunday2.update();
  sunday2.display();

  // Week 3 day and flower display

  fill(0);
  textSize(20);
  text("Week 3", 50, 670);
  textSize(15);
  textAlign(CENTER);
  text("Monday", 100, 700);
  text("Tuesday", 260, 700);
  text("Wednesday", 420, 700);
  text("Thursday", 580, 700);
  text("Friday", 740, 700);
  text("Saturday", 900, 700);
  text("Sunday", 1060, 700);

  monday3.update();
  monday3.display();
  tuesday3.update();
  tuesday3.display();
  wednesday3.update();
  wednesday3.display();
  thursday3.update();
  thursday3.display();
  friday3.update();
  friday3.display();
  saturday3.update();
  saturday3.display();
  sunday3.update();
  sunday3.display();
}


void drawKey() {
  fill(0);
  textSize(24);
  textAlign(LEFT);
  text("Key", 1170, 115);

  // TikTok
  pushMatrix();
  translate(1190, 238);
  monday1.drawPetal(225, 0, 2);
  popMatrix();

  // Instagram
  pushMatrix();
  translate(1190, 318);
  monday1.drawPetal(225, 0, 1);
  popMatrix();

  // YouTube
  pushMatrix();
  translate(1190, 398);
  monday1.drawPetal(225, 0, 3);
  popMatrix();

  // Spotify
  pushMatrix();
  translate(1190, 478);
  monday1.drawPetal(225, 0, 0);
  popMatrix();

  // WhatsApp
  pushMatrix();
  translate(1190, 558);
  monday1.drawPetal(225, 0, 4);
  popMatrix();

  fill(0);
  textSize(19);
  text("TikTok", 1240, 197);
  text("Instagram", 1240, 277);
  text("YouTube", 1240, 357);
  text("Spotify", 1240, 437);
  text("WhatsApp", 1240, 517);
  text("Petal size = minutes spent on each app.", 1170, 600);
  text("Rotation speed = total daily screen time", 1170, 625);
  text("Hover over flower to see its daily minutes", 1170, 650);
}
