String []deviceData;
String[][]data;

float shapeSize = 20;

void setup() {
  size (600, 600);
  textAlign (RIGHT);
  textSize(15);
  ellipseMode(CENTER);
  rectMode(CENTER);

  deviceData = loadStrings ("DevicesData.csv");

  data = new String [deviceData.length][];

  for (int i=0; i<deviceData.length; i++) {
    String [] dataItems = split(deviceData[i], ",");
    data [i] = new String [dataItems.length];

    for (int d=0; d< dataItems. length; d++) {
      data[i][d] = dataItems[d];
    }
  }
}
