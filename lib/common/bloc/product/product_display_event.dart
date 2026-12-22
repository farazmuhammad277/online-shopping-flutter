import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  final dynamic params;
ProductEvent({ this.params});
  @override
  List<Object?> get props => [params];
}

class ProductDisplayEvent extends ProductEvent{
  ProductDisplayEvent({ dynamic params}):super(params:params);
}
