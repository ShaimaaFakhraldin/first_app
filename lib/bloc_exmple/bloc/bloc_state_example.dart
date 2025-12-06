class BlocStateExample {
  String? message;
  int? id;
  BlocStateExample.init();
  BlocStateExample.withMessage({required this.message});
  BlocStateExample.withId({required this.id});
  BlocStateExample.withData({ this.id , this.message} );


}
