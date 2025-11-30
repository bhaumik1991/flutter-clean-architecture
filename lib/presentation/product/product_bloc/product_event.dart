class ProductEvent{}

class LoadProducts extends ProductEvent{
  final String token;
  LoadProducts(this.token);
}