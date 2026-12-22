import 'package:equatable/equatable.dart';

class ProductColorsEntity extends Equatable {
  // Keeping 'title' and 'hexCode' exactly as your data source defines them
  final String title;
  final String hexCode;

  ProductColorsEntity({required this.title, required this.hexCode});

  @override
  // TODO: implement props
  List<Object?> get props => [title,hexCode];
}
