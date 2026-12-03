//creating a class for one constellation
class Constellation{
 int charmsNo;
 int recognised;
 float rating;
 String[] charmNames;
 String where;
 
 PVector[] locations;
 boolean[] recognisedCharms;
 float centerX , centerY;
 
 

//drawing the constellation
 Constellation(int charmsNo, int recognised, float rating, String[] charmNames, String where, float x, float y)  {
  this.charmsNo = charmsNo;
  this.recognised = recognised;
  this.rating = rating;
  this.charmNames = charmNames;
  this.where = where;
  this.centerX = x;
  this.centerY = y;
  
  locations = new PVector[charmsNo];
  recognisedCharms = new boolean[charmsNo];
  
  //form stars
  float starDistance = TWO_PI / charmsNo;
  for(int i = 0; i < charmsNo; i++)  {
    float angle = i * starDistance + random(-0.3, 0.3);
    float dist = random(15, 35);
    
    //reference: https://processing.org/examples/sine.html
    locations[i] = new PVector(centerX + cos(angle) * dist, centerY + sin(angle)*dist);
    
    //recognised stars
    recognisedCharms[i] = (i < recognised);
  }
}

//drawing the constellation
void display()  {
  stroke(100,150,200,120);
  strokeWeight(1.5);
  for (int i = 0; i < locations.length - 1; i++)  {
    line(locations[i].x, locations[i].y, locations[i+1].x, locations[i+1].y);
  }
  
  //drawing stars
  for (int i = 0; i < locations.length; i++)  {
    if(recognisedCharms[i]) {
   //shining star(recognised)
   noStroke();
   fill(255,255,180, 40);
   ellipse(locations[i].x, locations[i].y,14,14);
   fill(255, 255, 150, 100);
   ellipse(locations[i].x, locations[i].y,9,9);
   fill(255,255,120);
   ellipse(locations[i].x, locations[i].y,4,4);
    }
    else  {
     //not shining star(not recognised)
     fill(150,150,150);
     noStroke();
     ellipse(locations[i].x, locations[i].y,7,7);

    }
  }
}

boolean hovered()  {
 return dist(mouseX, mouseY, centerX, centerY) < 45;
 }
 
 void otherData()  {
   if (!hovered()) return;
   
   
   
   //small tab to show other data when mouse hovers over constellation
   fill(20,20,40,230);
   stroke(200);
   rectMode(CENTER);
   rect(centerX, centerY - 50, 180, 50, 6);
   
   fill(255);
   textSize(10);
   textAlign(CENTER, CENTER);
   text("rating: " + rating, centerX, centerY - 63);
   text("location: " + where, centerX, centerY - 50);
   text("charms: " + join(charmNames, ", "), centerX, centerY - 37);
 }
 
}

ArrayList<Constellation> Constellations;

void setup()  {
  size(1200,800);
  Constellations = new ArrayList<Constellation>();
  
  //load cvs file
  // references: https://processing.org/examples/loadsavetable.html
  Table table = loadTable("charms data.csv");
  int totalRows = table.getRowCount();
  
  //spacing
  int column = 8;
  float spacingX = width / 9.0;
  float spacingY = height / (float)((totalRows / column) + 2);
  
  for(int i = 1; i < totalRows; i++)  {
    TableRow row = table.getRow(i);
    
    int charmsNo = row.getInt(0);
    int recognised = row.getInt(1);
    float rating = row.getFloat(2);
    String charmsText = row.getString(3);
    String[] charmNames = split(charmsText, ",");
    String where = row.getString(4);
    
    for(int j = 0; j < charmNames.length; j++)  {
      charmNames[j] = trim(charmNames[j]);
    }
    
    int column1 = (i-1) % column;
    int rowNo = (i-1) / column;
    float x = spacingX * (column1 + 1);
    float y = max(80, spacingY * (rowNo + 2));
    
    Constellations.add(new Constellation(charmsNo, recognised, rating, charmNames, where, x, y));
  }
  
}

void draw()  {
  background(10,10,25);
  for (Constellation c : Constellations)  {
    c.display();
  }
  
  for (Constellation c : Constellations)  {
    c.otherData();
  }
}
