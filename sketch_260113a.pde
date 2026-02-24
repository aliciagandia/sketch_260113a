import processing.pdf.*;
PFont myfont;
boolean Record;
boolean Check;
float g;
int inc;
void setup(){
 size(500,500);
 myfont=createFont("Sekuya-Regular.ttf",30);
}
void draw(){
  if(Record){
 beginRecord(PDF,"socunaa-###.pdf");
  }
  background(60);
  textFont(myfont);
  for(float posx=10; posx<width-10; posx=posx+30){
  for(float posy=30; posy<height-30; posy=posy+30){
  pushMatrix();
  translate(posx,posy);
  if (g>=360){
    Check=false;
  }
  if(g<=0){
      Check=true;
    }
    if(Check==false){
      inc=1;
    }
    if(Check==true){
      inc=-1;
    }
  g=g+inc;
  rotate(radians(g));
  text("a",17.5, 8);
  popMatrix();
   }
  }
  if(Record){
   endRecord();
   Record=false;
  }
  println(Record);
}
  void mousePressed(){
    Record=true;
  endRecord();
}
