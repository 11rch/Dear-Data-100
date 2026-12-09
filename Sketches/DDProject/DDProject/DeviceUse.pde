class DeviceUse {
  // These are variables containing my different data categories
  String date;
  String time;
  String device;
  float hours;
  String category;
  String app;

  // These variables will be storing the position of the shapes which represent my data
  float hpos;
  float vpos;

  float shapeSize;

  // This is the constructor which will allow for each value from my data to get stored into it's variables for the obejct
  DeviceUse(String inputDate, String inputTime, String inputDevice, float inputHours, String inputCategory, String inputApp, float inputHpos, float inputVpos) {

    date = inputDate;
    time = inputTime;
    device = inputDevice;
    hours = inputHours;
    category = inputCategory;
    app = inputApp;

    hpos = inputHpos;
    vpos = inputVpos;

    // Calculating the size of the shape by using the hours spent
    shapeSize = 8 + hours * 2.5;
  }

  // This is the method to display the data as a shape
  void display() {

    // Deciding the colour of each shape based on the category
    if (category.equals("Entertainment")) {
      fill (168, 229, 100);
    } else if (category.equals("Education")) {
      fill(74, 148, 149);
    } else if (category.equals("Gaming")) {
      fill (124, 110, 206);
    } else if (category.equals("Socials")) {
      fill(234, 207, 163);
    }

    noStroke();

    // Deciding the actual shape based on the device type
    if (device.equals("Laptop")) {
      rect(hpos, vpos, shapeSize, shapeSize);
    } else if (device.equals("Phone")) {
      triangle (hpos, vpos - shapeSize/2,
        hpos - shapeSize/2,
        vpos + shapeSize/2,
        hpos + shapeSize/2,
        vpos + shapeSize/2);
    } else if (device.equals("PS5")) {
      circle(hpos, vpos, shapeSize);
    }
  }

  // Method for detecting whether mouse is hovering over a shape
  boolean isHovered() {
    float mouseDistance = dist(mouseX, mouseY, hpos, vpos);
    return mouseDistance < shapeSize / 2;
  }

  // This method will create the info box which shows when hovering over the shape
  void displayTooltip() {

    // Dimensions for the box
    float boxWidth = 220;
    float boxHeight = 150;

    // Position of box to be near the mouse
    float boxHpos = mouseX + 15;
    float boxVpos = mouseY + 15;

    // Ensures box doesn't go off the screen
    if (boxHpos + boxWidth > width) {
      boxHpos = mouseX - boxWidth - 15;
    }

    if (boxVpos + boxHeight > height) {
      boxVpos = mouseY - boxHeight - 15;
    }

    // Drawing the box itself
    rectMode(CORNER);
    fill(255);
    stroke(180);
    strokeWeight(1);

    rect(boxHpos, boxVpos, boxWidth, boxHeight, 6);

    // Display information for data set
    fill(50);
    textSize(13);
    textAlign(LEFT, TOP);

    text("Device Usage", boxHpos + 10, boxVpos + 10);

    text("Date: " + date, boxHpos + 10, boxVpos + 32);
    text("Time: " + time, boxHpos + 10, boxVpos + 50);
    text("Device: " + device, boxHpos + 10, boxVpos + 68);
    text("Hours Spent: " + hours, boxHpos + 10, boxVpos + 86);
    text("Category: " + category, boxHpos + 10, boxVpos + 104);
    text("App: " + app, boxHpos + 10, boxVpos + 122);

    // Restores original rectangle mode
    rectMode(CENTER);
  }
}
