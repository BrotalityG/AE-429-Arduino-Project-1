const int readPin = A0; // Analog pin #0, on board as A0
int lightLevel;

void setup() {
  Serial.begin(9600);
}

void loop() {
  lightLevel = analogRead(readPin);

  Serial.print("Light level: ");
  Serial.println(lightLevel);

  delay(25);
}
