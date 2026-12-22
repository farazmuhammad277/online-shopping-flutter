import 'dart:async';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:online_shopping/common/bloc/category/category_state.dart'; // For AppStatus

import '../../../data/category/source/category_firebase_services.dart';
import '../../../domain/category/enitity/category.dart';
import '../../../service_locator.dart';
import 'add_category_event.dart';
import 'add_category_state.dart';

class AddCategoryBloc extends Bloc<AddCategoryEvent, AddCategoryState> {
  AddCategoryBloc() : super(const AddCategoryState()) {
    on<PickCategoryImageEvent>(_onPickImage);
    on<SubmitCategoryEvent>(_onSubmitCategory);
  }

  FutureOr<void> _onPickImage(
    PickCategoryImageEvent event,
    Emitter<AddCategoryState> emit,
  ) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      emit(state.copyWith(selectedImage: File(image.path)));
    }
  }

  FutureOr<void> _onSubmitCategory(
    SubmitCategoryEvent event,
    Emitter<AddCategoryState> emit,
  ) async {
    if (state.selectedImage == null) {
      emit(
        state.copyWith(
          status: AppStatus.failure,
          message: "Please select an image",
        ),
      );
      return;
    }

    emit(state.copyWith(status: AppStatus.loading));

    try {
      // 1. Upload to Storage
      final service = s1<CategoryFirebaseServices>();
      final imageUrl = await service.uploadCategoryImage(state.selectedImage!);

      if (imageUrl.isNotEmpty) {
        // 2. Create Entity
        final newCategory = CategoryEntity(
          title: event.title,
          image: imageUrl,
          categoryId: event.categoryId,
        );

        // 3. Save to Firestore
        await service.addCategory(newCategory);

        emit(
          state.copyWith(
            status: AppStatus.success,
            message: "Category Added Successfully",
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: AppStatus.failure,
            message: "Image Upload Failed",
          ),
        );
      }
    } catch (e) {
      emit(state.copyWith(status: AppStatus.failure, message: e.toString()));
    }
  }
}
