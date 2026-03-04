
import 'package:equatable/equatable.dart';

class CategoryModel extends Equatable{
  final String name;
  final String image;

  const CategoryModel({required this.name, required this.image});

  @override
  // TODO: implement props
  List<Object?> get props => [name,image];

}
class ProductModel extends Equatable{
final String naame;
final String image;
final String images;
final String price;
final String rate;
final String rateCount;

  ProductModel({ required this.image, required this.price, required this.rate, required this.rateCount, required this.images, required this.naame});

  @override
  // TODO: implement props
  List<Object?> get props => [naame,image,price,rate,rateCount];



}