class CarConst {
  String image;
  int price;
  String category; // Category of the car (Standard, Comfort, Comfort+, Business, Electro)

  CarConst({
    required this.image,
    required this.price,
    required this.category,
  });
}

List<CarConst> cars = [
  CarConst(
    image: 'lib/assets/2.png',
    price: 100,
    category: 'Standard',
  ),
  CarConst(
    image: 'lib/assets/1.png',
    price: 150,
    category: 'Comfort',
  ),
  CarConst(
    image: 'lib/assets/1.png',
    price: 200,
    category: 'Comfort+',
  ),
  CarConst(
    image: 'lib/assets/3.png',
    price: 250,
    category: 'Business',
  ),
  CarConst(
    image: 'lib/assets/3.png',
    price: 180,
    category: 'Electro',
  ),
  CarConst(
   image: 'lib/assets/2.png',
  price: 100, 
  category:"Shaharlarga", 
  ),
];
