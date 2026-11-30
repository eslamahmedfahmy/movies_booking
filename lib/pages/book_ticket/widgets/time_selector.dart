import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_booking/constants.dart';
import 'package:movies_booking/cubit/movies_cubit.dart';

class TimeSelector extends StatelessWidget {
  const TimeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MoviesCubit, MoviesState>(
      buildWhen: (a, b) => a.time != b.time,
      builder: (context, state) {
        return Wrap(
          spacing: 10,
          children: [
            for (final t in showTimes)
              ChoiceChip(
                label: Text(t),
                selected: state.time == t,
                selectedColor: Colors.yellow,
                backgroundColor: Colors.white24,
                labelStyle: TextStyle(color: state.time == t ? Colors.black : Colors.white),
                onSelected: (_) => context.read<MoviesCubit>().loadSeats(time: t),
              ),
          ],
        );
      },
    );
  }
}
