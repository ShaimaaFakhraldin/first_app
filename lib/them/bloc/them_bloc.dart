import 'package:first_app/them/bloc/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'events.dart';

class ThemBloc extends Bloc<ThemEvent,ThemSate >{
  ThemBloc():super(ThemSate());
}
