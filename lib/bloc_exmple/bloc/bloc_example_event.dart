class BlocExampleEvent {

}
class BlocExampleGetMessageEvent  extends BlocExampleEvent {
  String message;
  BlocExampleGetMessageEvent({required this.message});
}

class BlocExampleSignInEvent  extends BlocExampleEvent {
  int id;
  BlocExampleSignInEvent({required this.id});
}
