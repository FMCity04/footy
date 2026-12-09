Table table;
ArrayList<Player> players = new ArrayList<Player>();
PImage pitch;
// holds csv data, stores all players and holds background pitch image

void setup() {
  size(800, 860);
  table = loadTable("footballers.csv", "header");
  pitch = loadImage("piitch.png");
  // loads pitch and csv file and uses row 1 as column headers

  for (int i = 0; i < table.getRowCount(); i++) {
    TableRow r = table.getRow(i);
    players.add(new Player(
    // loops through every row in the table, gets it, and creates a player object and adds it
      r.getString("name"),
      r.getString("starting_club"),
      // reads name and club
      r.getInt("made_it") == 1,
      // 1 is true and everything else is false
      r.getFloat("peak_market_value_eur"),
      r.getFloat("appearances_top_tier"),
      r.getFloat("prospect_year")
      // reads stats
    ));
  }
}


void draw() {
  image(pitch, 0, 0, 800, 760);

  int countLeft = 0;
  int countRight = 0;
  // counts how many players made it and didnt make it have been placed so far
  Player hovered = null;
  // stores which player its hovering over, null if none

  for (int i = 0; i < players.size(); i++) {
    Player p = players.get(i);
    // loops through every player and gets it
    float x;
    float y;
    // shows on X and Y where the player will be drawn

    if (p.made) { // made it side
      int col = countLeft % 7;
      int row = countLeft / 7;
      // column and row number in the grid
      x = 50 + col * 52;
      y = 130 + row * 52;
      // starting positions of of the balls on X and Y between columns and rows respectively
      countLeft++; // adds player to left counter
    } else { // didnt make it side
      int col = countRight % 7;
      int row = countRight / 7;
      // column and row number in the grid
      x = 430 + col * 52;
      y = 130 + row * 52;
      // starting positions of the balls across X and down Y between columns and rows respectively
      countRight++; // adds player to right counter
    }

    drawBall(x, y, p.c1, p.c2); // draws ball using the two club colours

    if (dist(mouseX, mouseY, x, y) < 16) { // checks if mouse is inside radius of ball
      hovered = p; // marks player as hovered player
    }
  }

  drawTitles(countLeft, countRight);
  // draws heading with their counts
  drawInfoBar(hovered);
 // draws bottom bar showing stats for hovered player
}

void drawBall(float x, float y, color c1, color c2) { // draws circle two two colours using club colours c1 and c2
  stroke(20); // sets dark background to avoid blending colour into pitch line
  fill(c1);
  ellipse(x, y, 32, 32);
  // sets main shirt colour for outer (bigger) circle and draws the outer circle

  noStroke(); // turns off outline for inner circle
  fill(c2);
  ellipse(x, y, 14, 14);
  // sets second shirt colour for inner (smaller) circle and draws the inner circle
}

void drawTitles(int leftCount, int rightCount) {
  fill(255);
  textSize(26);
  // draws the header, sets colour and font size
  textAlign(CENTER, CENTER);
  text("Made it (" + leftCount + ")", 206, 60);
  text("Didn't make it (" + rightCount + ")", 586, 60);
  // draws left and right title and total counts
}

void drawInfoBar(Player p) {
  fill(20, 70, 30);
  noStroke();
  rect(0, 760, 800, 100);
  // draws the bottom bar, sets its background colour and shows stats when hovering

  fill(255);
  textAlign(LEFT, CENTER);

  if (p != null) { // runs when player ball is hovered
    textSize(16); // font size for name and club
    text(p.name + " (" + p.club + ")", 30, 792); // shows player name and starting club
    textSize(13);
    text("Peak value: EUR " + nf(p.val / 1000000.0, 0, 1) + "m  |  Top-tier apps: " + int(p.app) + "  |  Prospect year: " + int(p.yr), 30, 824); // formats and prints the three stats
  } else {
    textSize(14);
    text("Hover over a ball to see the player's stats.", 30, 810); // displays promp text
  }
}

class Player {
  String name;
  String club;
  boolean made;
  float val;
  float app;
  float yr;
  color c1;
  color c2;
  // everything about player

  Player(String name, String club, boolean made, float val, float app, float yr) { // builds the player
    this.name = name;
    this.club = club;
    this.made = made;
    this.val = val;
    this.app = app;
    this.yr = yr;
    // saves everything into the object
    setClubColours(club); // picks main and second colour based on starting club
  }

  void setClubColours(String clubName) { // matches club name to shirt colours
    String s = clubName.toLowerCase();
    c1 = color(180);
    c2 = color(60);
    // default colour if there is no match

    if (s.contains("monaco")) { c1 = color(220, 30, 40); c2 = color(255); }
    else if (s.contains("molde")) { c1 = color(0, 80, 180); c2 = color(255); }
    else if (s.contains("birmingham")) { c1 = color(20, 60, 160); c2 = color(255); }
    else if (s.contains("flamengo")) { c1 = color(210, 25, 35); c2 = color(20); }
    else if (s.contains("bayern")) { c1 = color(220, 25, 40); c2 = color(255); }
    else if (s.contains("arsenal")) { c1 = color(225, 30, 40); c2 = color(255); }
    else if (s.contains("manchester") || s.contains("man ")) { c1 = color(215, 25, 35); c2 = color(255); }
    else if (s.contains("leverkusen")) { c1 = color(20); c2 = color(220, 30, 40); }
    else if (s.contains("barcelona")) { c1 = color(15, 45, 130); c2 = color(165, 20, 50); }
    else if (s.contains("saint-etienne") || s.contains("st-etienne")) { c1 = color(25, 135, 65); c2 = color(255); }
    else if (s.contains("real madrid")) { c1 = color(255); c2 = color(215, 175, 40); }
    else if (s.contains("santos")) { c1 = color(255); c2 = color(20); }
    else if (s.contains("west ham")) { c1 = color(120, 25, 60); c2 = color(90, 185, 235); }
    else if (s.contains("liverpool")) { c1 = color(210, 25, 35); c2 = color(255); }
    else if (s.contains("lille")) { c1 = color(210, 25, 35); c2 = color(255); }
    else if (s.contains("rennes")) { c1 = color(215, 25, 35); c2 = color(20); }
    else if (s.contains("bordeaux")) { c1 = color(20, 35, 95); c2 = color(255); }
    else if (s.contains("dortmund")) { c1 = color(250, 210, 15); c2 = color(20); }
    else if (s.contains("chelsea")) { c1 = color(20, 75, 180); c2 = color(255); }
    else if (s.contains("tottenham")) { c1 = color(255); c2 = color(20, 35, 80); }
    else if (s.contains("psv") || s.contains("eindhoven")) { c1 = color(220, 25, 35); c2 = color(255); }
    else if (s.contains("inter")) { c1 = color(20, 65, 165); c2 = color(20); }
    else if (s.contains("malaga")) { c1 = color(35, 155, 235); c2 = color(255); }
    else if (s.contains("ac milan") || s.contains("milan")) { c1 = color(210, 25, 35); c2 = color(20); }
    else if (s.contains("dinamo")) { c1 = color(25, 90, 190); c2 = color(255); }
    else if (s.contains("porto")) { c1 = color(20, 85, 185); c2 = color(255); }
    else if (s.contains("rangers")) { c1 = color(20, 75, 185); c2 = color(255); }
    else if (s.contains("benfica")) { c1 = color(215, 25, 35); c2 = color(255); }
    else if (s.contains("nice")) { c1 = color(20); c2 = color(215, 25, 35); }
    else if (s.contains("crystal palace")) { c1 = color(25, 80, 180); c2 = color(215, 25, 35); }
    else if (s.contains("roma")) { c1 = color(145, 25, 45); c2 = color(240, 185, 25); }
    else if (s.contains("juventus")) { c1 = color(255); c2 = color(20); }
    else if (s.contains("fulham")) { c1 = color(255); c2 = color(20); }
    else if (s.contains("anderlecht")) { c1 = color(95, 45, 145); c2 = color(255); }
    else if (s.contains("paris") || s.contains("psg")) { c1 = color(25, 45, 105); c2 = color(215, 25, 35); }
    else if (s.contains("ajax")) { c1 = color(255); c2 = color(215, 25, 35); }
    else if (s.contains("sporting")) { c1 = color(25, 130, 65); c2 = color(255); }
    else if (s.contains("valencia")) { c1 = color(255); c2 = color(20); }
    else if (s.contains("salzburg")) { c1 = color(255); c2 = color(215, 25, 35); }
    else if (s.contains("basel")) { c1 = color(155, 20, 40); c2 = color(20, 55, 135); }
    else if (s.contains("brescia")) { c1 = color(25, 95, 195); c2 = color(255); }
    else if (s.contains("genk")) { c1 = color(25, 95, 195); c2 = color(255); }
    else if (s.contains("bilbao") || s.contains("athletic")) { c1 = color(215, 25, 35); c2 = color(255); }
    else if (s.contains("mainz")) { c1 = color(215, 25, 35); c2 = color(255); }
    else if (s.contains("shrewsbury")) { c1 = color(25, 95, 195); c2 = color(245, 205, 25); }
    else if (s.contains("partizan")) { c1 = color(20); c2 = color(255); }
    else if (s.contains("schalke")) { c1 = color(20, 85, 190); c2 = color(255); }
    else if (s.contains("bochum")) { c1 = color(20, 85, 190); c2 = color(255); }
    else if (s.contains("hoffenheim")) { c1 = color(25, 95, 195); c2 = color(255); }
    else if (s.contains("hamburg")) { c1 = color(255); c2 = color(20, 65, 155); }
    else if (s.contains("lyon")) { c1 = color(255); c2 = color(25, 55, 145); }
  }
}
