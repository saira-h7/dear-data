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
 Constellation(int charmsNo, int recognised, float rating, String[] charmsNames, String where, PVector[] locations, boolean[] recognisedCharms, float x, float y)  {
  this.charmsNo = charmsNo;
  this.recognised = recognised;
  this.rating = rating;
  this.charmNames = charmsNames;
  this.where = where;
  this.locations = locations;
  this.recognisedCharms = recognisedCharms;
  this.centerX = x;
  this.centerY = y;
  
  locations = new PVector[charmsNo];
  recognisedCharms = new boolean[charmsNo];
}
}

//drawing the constellation




// one constelation per person
//one star per charm
//shining stars for the one i recognise
//when mouse hovers over - tells what the charm is
// clicking the constellation - shows where it was found and the rating
