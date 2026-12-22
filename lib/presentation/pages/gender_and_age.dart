import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../common/bloc/button_bloc/button_bloc.dart';
import '../../common/bloc/button_bloc/button_event.dart';
import '../../common/bloc/button_bloc/button_state.dart';
import '../../common/widget/ages.dart';
import '../../common/widget/button.dart';
import '../../data/auth/model/user_cre_req.dart';
import '../bloc/AgeSelectionBloc/ageselection_bloc.dart';
import '../bloc/AgeSelectionBloc/ageselection_state.dart';
import '../bloc/display_age/display_age_bloc.dart';
import '../bloc/display_age/display_age_event.dart';
import '../bloc/genderbloc/gender_bloc.dart';
import '../bloc/genderbloc/gender_event.dart';
import '../bloc/genderbloc/gender_state.dart';

class GenderAndAge extends StatefulWidget {
  final UserCreation userCreation;

  const GenderAndAge({super.key, required this.userCreation});

  @override
  State<GenderAndAge> createState() => _GenderAndAgeState();
}

class _GenderAndAgeState extends State<GenderAndAge> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => GenderBloc()),
        BlocProvider(create: (_) => AgeselectionBloc()),
        BlocProvider(create: (_) => DisplayAgeBloc()..add(DisplayAge())),
        BlocProvider(create: (_) => ButtonBloc()),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text("Profile Setup")),
        body: Column(
          children: [
            const SizedBox(height: 20),

            // GENDER
            BlocBuilder<GenderBloc, GenderState>(
              builder: (context, state) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _gender(context, "Men", state),
                    _gender(context, "Women", state),
                  ],
                );
              },
            ),

            const SizedBox(height: 30),

            // AGE SELECTOR
            BlocBuilder<AgeselectionBloc, SelectAgeState>(
              builder: (context, state) {
                return GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (bottomSheetContext) {
                        return MultiBlocProvider(
                          providers: [
                            BlocProvider.value(
                              value: context.read<AgeselectionBloc>(),
                            ),
                            BlocProvider.value(
                              value: context.read<DisplayAgeBloc>(),
                            ),
                          ],
                          child: const Ages(),
                        );
                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      state.selectAge ?? "Select Age",
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 40),

            // BUTTON
            BlocListener<ButtonBloc, ButtonState>(
              listener: (context, state) {
                if (state.status == ButtonStatus.success) {
                  Navigator.popUntil(context, (route) => route.isFirst);
                }

                if (state.status == ButtonStatus.fail) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              child: BlocBuilder<ButtonBloc, ButtonState>(
                builder: (context, state) {
                  return BasicAppButton(
                    title: state.status == ButtonStatus.loading
                        ? "Loading..."
                        : "Finish",
                    onPressed: () {
                      final gender = context
                          .read<GenderBloc>()
                          .state
                          .selectGender;

                      final age = context
                          .read<AgeselectionBloc>()
                          .state
                          .selectAge;

                      if (gender == null || age == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Select gender and age"),
                          ),
                        );
                        return;
                      }

                      final updatedUser = widget.userCreation
                        ..gender = gender
                        ..age = age;

                      context.read<ButtonBloc>().add(SignUpEvent(updatedUser));
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _gender(BuildContext context, String text, GenderState state) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: state.selectGender == text
            ? Colors.purple
            : Colors.grey,
      ),
      onPressed: () {
        context.read<GenderBloc>().add(SelectGender(gender: text));
      },
      child: Text(text),
    );
  }
}
