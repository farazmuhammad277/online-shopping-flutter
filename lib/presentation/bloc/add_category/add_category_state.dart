import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:online_shopping/common/bloc/category/category_state.dart'; // Reuse your AppStatus

class AddCategoryState extends Equatable {
  final File? selectedImage;
  final AppStatus status;
  final String message;

  const AddCategoryState({
    this.selectedImage,
    this.status = AppStatus.success, // Initial status is success/idle
    this.message = "",
  });

  AddCategoryState copyWith({
    File? selectedImage,
    AppStatus? status,
    String? message,
  }) {
    return AddCategoryState(
      selectedImage: selectedImage ?? this.selectedImage,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [selectedImage, status, message];
}
