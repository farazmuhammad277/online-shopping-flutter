import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../presentation/bloc/AgeSelectionBloc/ageselection_bloc.dart';
import '../../presentation/bloc/AgeSelectionBloc/ageselection_event.dart';
import '../../presentation/bloc/display_age/display_age_bloc.dart';
import '../../presentation/bloc/display_age/display_age_state.dart';

class Ages extends StatelessWidget {
  const Ages({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DisplayAgeBloc, DisplayAgeState>(
      builder: (context, state) {
        if (state.status == AppStatus.loading) {
          return const SizedBox(
            height: 300,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.status == AppStatus.fail) {
          return SizedBox(
            height: 300,
            child: Center(child: Text(state.message)),
          );
        }

        return SizedBox(
          height: 400,
          child: ListView.separated(
            itemCount: state.age.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final ageValue = state.age[index];

              return ListTile(
                title: Text(ageValue),
                onTap: () {
                  context.read<AgeselectionBloc>().add(
                    SelectAge(age: ageValue),
                  );

                  Navigator.pop(context);
                },
              );
            },
          ),
        );
      },
    );
  }
}
