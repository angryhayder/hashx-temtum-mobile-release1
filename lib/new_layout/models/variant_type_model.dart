


import 'package:tourist/new_layout/models/variant_model.dart';

class VariantTypeModel{
  String title;
  String subTitle;
  bool isRequired;
  List<VariantModel>variants;

  VariantTypeModel(this.title, this.subTitle, this.isRequired, this.variants);
}