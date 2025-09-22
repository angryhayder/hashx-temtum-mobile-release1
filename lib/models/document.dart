import 'dart:io';

abstract class Document {}

class Passport extends Document {
  File? image;

  Passport();
}

class NationalId extends Document {
  File? frontSide;
  File? backSide;

  NationalId();
}

class DriverLicence extends Document {
  File? frontSide;
  File? backSide;

  DriverLicence();
}
