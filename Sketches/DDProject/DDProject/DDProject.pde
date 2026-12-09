String []deviceData;
String[][]data;

DeviceUse[] observations;
String[] dates;

// These are the measurements for the timeline which the objects will be located on
float timelineStart = 120;
float pixelsPerHour = 38;

float firstRow = 100;
float rowSpacing = 25;

void setup() {
  size (1100, 620);
  ellipseMode(CENTER);
  rectMode(CENTER);

  deviceData = loadStrings ("DevicesData.csv");

  data = new String [deviceData.length][];

  for (int rowI=0; rowI<deviceData.length; rowI++) {
    String [] dataItems = split(deviceData[rowI], ",");
    data [rowI] = new String [dataItems.length];

    for (int columnI=0; columnI< dataItems. length; columnI++) {
      data[rowI][columnI] = dataItems[columnI];
    }
  }

  // Removing unwanted characters as first data set is appearing wrong
  data[0][0] = data[0][0].replace("\uFEFF", "");
  data[0][0] = data[0][0].replace("?", "");

  // Creating object array
  observations = new DeviceUse[data.length];

  String currentDate = data[0][0];
  int dayIndex = 0;

  // Creates dates array and stores first date
  dates = new String[1];
  dates[0] = currentDate;

  // This will create a DeviceUse object for each observation (data set)
  for (int rowI = 0; rowI < data.length; rowI++) {

    // This will split the time data into hours and minutes
    String[] timeParts = split(data[rowI][1], ':');

    int recordedHour = int(timeParts[0]);
    int recordedMinute = int(timeParts[1]);

    // Converts the time into decimal form
    float decimalTime = recordedHour + recordedMinute / 60.0;

    // Calculates horizontal pos for timeline
    float timelineHpos = timelineStart + decimalTime * pixelsPerHour;

    // Checks change in date
    if (!data[rowI][0].equals(currentDate)) {
      dayIndex++;
      currentDate = data[rowI][0];
      // Next line adds new dates to the dates array
      dates = append(dates, currentDate);
    }

    // Calculatees vertical pos for timeline
    float timelineVpos = firstRow + dayIndex * rowSpacing;

    observations[rowI] = new DeviceUse (
      data[rowI][0],
      data[rowI][1],
      data[rowI][2],
      float(data[rowI][3]),
      data[rowI][4],
      data[rowI][5],
      timelineHpos, timelineVpos);
  }
}

void draw() {
  background(250);

  // Calls drawTimeline method to draw the actual timeline and labels
  drawTimeline();

  // Calls drawKey method to draw the key and the titles
  drawKey();

  // This will display each observation (data set)
  for (int rowI = 0; rowI < observations.length; rowI++) {
    observations[rowI].display();
  }

  // This loop will check if the mouse is hovering over a shape
  for (int rowI = 0; rowI < observations.length; rowI++) {

    if (observations[rowI].isHovered()) {
      observations[rowI].displayTooltip();
      break;
    }
  }
}

// This method will draw the timeline's labels and guidelines
void drawTimeline() {
  // This loop is for horizontal guideline and date label
  for (int dateI = 0; dateI < dates.length; dateI++) {
    float labelVpos = firstRow + dateI * rowSpacing;

    // This draws the horizontal guideline
    stroke(225);
    strokeWeight(1);

    line(timelineStart, labelVpos, timelineStart + 24 * pixelsPerHour, labelVpos);

    // This will draw the date label
    fill(80);
    textSize(12);
    textAlign(RIGHT, CENTER);

    text(dates[dateI], timelineStart - 15, labelVpos);
  }

  // This loop is for vertical guideline and time label
  for (int hourI = 0; hourI <= 24; hourI +=2) {
    float labelHpos = timelineStart + hourI * pixelsPerHour;

    // This draws the vertical guideline
    stroke(225);
    strokeWeight(1);

    line(labelHpos, firstRow - rowSpacing / 2, labelHpos, firstRow + (dates.length - 1) * rowSpacing + rowSpacing / 2);

    // This draws the time label
    fill(80);
    textSize(12);
    textAlign(CENTER, CENTER);

    text(nf(hourI, 2) + ":00", labelHpos, firstRow - 25);
  }
}

// This method is to draw the title and key for the visuals
void drawKey() {

  // Draws the title
  fill(50);
  textAlign(LEFT, CENTER);
  textSize(23);

  text ("My Device Usage", 25, 20);

  // Draws the subtitle
  fill(100);
  textSize(11);

  text(observations.length + " observations of my personal device usage.", 25, 40);

  // Draws instructions
  text("Hover over the shape for full details.", 25, 55);

  // Draws heading for device key
  fill(50);
  textSize(12);
  text("Device", 300, 15);

  // Draws shapes
  fill (120);
  noStroke();
  rectMode(CENTER);

  rect(306, 35, 12, 12);
  triangle(379, 29, 373, 41, 385, 41);
  circle(447, 35, 12);

  // Draws device labels
  fill(50);
  textSize(11);

  text("Laptop", 318, 35);
  text("Phone", 391, 35);
  text("PS5", 459, 35);

  // Draws heading for category key
  fill(50);
  textSize(12);
  text("Category", 520, 15);

  // Entertainment
  fill(168, 229, 100);
  rect(526, 35, 12, 12);

  // Education
  fill(74, 148, 149);
  rect(656, 35, 12, 12);

  // Gaming
  fill(124, 110, 206);
  rect(526, 53, 12, 12);

  // Socials
  fill(234, 207, 163);
  rect(656, 53, 12, 12);

  // Draws category labels
  fill(50);
  textSize(11);

  text("Entertainment", 538, 35);
  text("Education", 668, 35);
  text("Gaming", 538, 53);
  text("Socials", 668, 53);

  // Draws heading for hours spent key
  fill(50);
  textSize(12);
  textAlign(LEFT, CENTER);

  text("Hours Spent", 810, 15);

  // Draws different shape sizes
  for (int hourI = 1; hourI <=6; hourI++) {
    float keyShapeSize = 8 + hourI * 2.5;
    float keyHpos = 820 + (hourI - 1) * 42;

    // Draws example shape
    fill(120);
    noStroke();

    rect(keyHpos, 37, keyShapeSize, keyShapeSize);

    // Draws hours label
    fill(50);
    textSize(10);
    textAlign(CENTER, CENTER);

    text(hourI + "h", keyHpos, 60);
  }
}
