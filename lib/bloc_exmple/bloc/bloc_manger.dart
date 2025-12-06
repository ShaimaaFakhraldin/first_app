import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc_example_event.dart';
import 'bloc_state_example.dart';

class BlocManger  extends Bloc<BlocExampleEvent ,BlocStateExample>{
  BlocManger():super(BlocStateExample.init()){
on<BlocExampleGetMessageEvent>((event  ,emit){
  emit(BlocStateExample.withMessage(message: event.message));

});
  }

}
