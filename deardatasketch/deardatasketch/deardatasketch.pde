//creating a class for the constellations
class Constellation{
 int charmsNo;
 int recognised;
 float rating;
 String[] charmNames;
 String where;
 
 PVector[] locations;
 boolean[] recognisedCharms;
 float centerX , centerY;
 
 

//constructor method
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
  
  //starts position
  for(int i = 0; i < charmsNo; i++)  {
    
    
    float angle = i * 8;
    float distance = random(10, 30);
    
    //reference(for line 35): https://processing.org/examples/sine.html
    locations[i] = new PVector(centerX + cos(angle) * distance, centerY + sin(angle)*distance);
    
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
  
  boolean isHovered = hovered();
  
  //drawing stars
  for (int i = 0; i < locations.length; i++)  {
    if(recognisedCharms[i]) {
   //shining star(recognised)
   noStroke();
   
   //sparkling based on rating (when hovered)
   float sparkle = 0;
   if (isHovered && rating > 0)  {
    float speed = rating * 0.2; 
    // refernces( for line 64): https://forum.processing.org/beta/num_1274780814.html
    // https://stackoverflow.com/questions/54382624/sine-function-to-vary-object-heights-in-p5-js
    sparkle = sin(frameCount * speed + i)*(rating *4);
   }
   
   fill(255,255,180, 40);
   ellipse(locations[i].x, locations[i].y,14+ sparkle,14+ sparkle);
   fill(255, 255, 150, 100);
   ellipse(locations[i].x, locations[i].y,9+sparkle * 0.6 ,9 + sparkle * 0.6);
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
   rectMode(CENTER);
   rect(centerX, centerY - 43, 180, 30, 6);
   
   fill(255);
   textSize(11);
   textAlign(CENTER, CENTER);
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
    
    float x = 0;
    float y = 0;
    boolean overlap = true;

    //prevent overlap
    while (overlap )  {
      x = random(100, width - 100);
      y = random(100, height - 100);
      overlap = false;
      
      for (Constellation constellation : Constellations)  {
       if(dist(x, y, constellation.centerX, constellation.centerY) < 60)  {
         overlap = true;
         break;
       }
      }
    }
    
    
    Constellations.add(new Constellation(charmsNo, recognised, rating, charmNames, where, x, y));
  }
  
}

void draw()  {
  background(10,10,25);
  for (Constellation constellation : Constellations)  {
    constellation.display();
  }
  
  for (Constellation constellation : Constellations)  {
    constellation.otherData();
  }
}
