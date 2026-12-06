import 'package:flutter_ecommerce/models/favorite_dummy_model.dart';
import 'package:flutter_ecommerce/models/menu_button_model.dart';
import 'package:flutter_ecommerce/models/product_model.dart';

const List<String> productCategories = [
  'Semua',
  'Sembako',
  'Elektronik',
  'Pakaian',
  'Makanan',
  'Minuman'
];

const List<ProductModel> dummyProducts = [
  ProductModel(
    id: '1',
    name: 'Headphone Bluetooth JBL Tune 520BT Premium Wireless Bass',
    imageUrl: 'https://picsum.photos/seed/headphone/300/300',
    price: 499000,
    originalPrice: 799000,
    discountPercent: 38,
    rating: 4.8,
    sold: 12500,
    location: 'Jakarta',
    category: 'Elektronik',
    isFreeShipping: true,
    isOfficial: true,
  ),

  ProductModel(
    id: '2',
    name: 'Kemeja Pria Lengan Panjang Slim Fit Polos Formal Casual',
    imageUrl: 'https://picsum.photos/seed/kemeja/300/300',
    price: 149000,
    originalPrice: 199000,
    discountPercent: 25,
    rating: 4.5,
    sold: 8500,
    location: 'Bandung',
    category: 'Pakaian',
    isFreeShipping: false,
    isOfficial: false,
  ),

  ProductModel(
    id: '3',
    name: 'Smartphone Samsung Galaxy A52 128GB',
    imageUrl: 'https://picsum.photos/seed/smartphone/300/300',
    price: 3999000,
    originalPrice: 4999000,
    discountPercent: 20,
    rating: 4.7,
    sold: 15000,
    location: 'Jakarta',
    category: 'Elektronik',
    isFreeShipping: true,
    isOfficial: true,
  ),
ProductModel(
    id: '4',
    name: 'Smartphone Samsung Galaxy A52 128GB',
    imageUrl: 'https://picsum.photos/seed/smartphone/300/300',
    price: 3999000,
    originalPrice: 4999000,
    discountPercent: 20,
    rating: 4.7,
    sold: 15000,
    location: 'Jakarta',
    category: 'Elektronik',
    isFreeShipping: true,
    isOfficial: true,
  ),

  ProductModel(
    id: '5',
    name: 'Sepatu Sneakers Pria Casual Sporty',
    imageUrl: 'https://picsum.photos/seed/sepatu/300/300',
    price: 299000,
    originalPrice: 399000,
    discountPercent: 25,
    rating: 4.3,
    sold: 7000,
    location: 'Bandung',
    category: 'Pakaian',
    isFreeShipping: false,
    isOfficial: false,
  ),



  ProductModel(
    id: '6',
    name: 'Minyak Goreng 2L',
    imageUrl: 'https://picsum.photos/seed/minyak/300/300',
    price: 25000,
    originalPrice: 30000,
    discountPercent: 17,
    rating: 4.1,
    sold: 4000,
    location: 'Surabaya',
    category: 'Sembako',
    isFreeShipping: true,
    isOfficial: false,
  ),



  ProductModel(
    id: '7',
    name: 'Jus avocado negro',
    imageUrl: 'https://picsum.photos/seed/beras/300/300',
    price: 75000,
    originalPrice: 90000,
    discountPercent: 17,
    rating: 4.6,
    sold: 6000,
    location: 'Jakarta',
    category: 'Makanan',
    isFreeShipping: true,
    isOfficial: true,
  ),
  ProductModel(
    id: '8',
    name: 'Jus avocado negro',
    imageUrl: 'https://picsum.photos/seed/beras/300/300',
    price: 75000,
    originalPrice: 90000,
    discountPercent: 17,
    rating: 4.6,
    sold: 6000,
    location: 'Jakarta',
    category: 'Makanan',
    isFreeShipping: true,
    isOfficial: true,
  ),
  ProductModel(
    id: '9',
    name: 'Jus avocado negro',
    imageUrl: 'https://picsum.photos/seed/beras/300/300',
    price: 75000,
    originalPrice: 90000,
    discountPercent: 17,
    rating: 4.6,
    sold: 6000,
    location: 'Jakarta',
    category: 'Makanan',
    isFreeShipping: true,
    isOfficial: true,
  ),
  ProductModel(
    id: '10',
    name: 'Jus avocado negro',
    imageUrl: 'https://picsum.photos/seed/beras/300/300',
    price: 75000,
    originalPrice: 90000,
    discountPercent: 17,
    rating: 4.6,
    sold: 6000,
    location: 'Jakarta',
    category: 'Makanan',
    isFreeShipping: true,
    isOfficial: true,
  ),
  ProductModel(
    id: '11',
    name: 'Jus avocado negro',
    imageUrl: 'https://picsum.photos/seed/beras/300/300',
    price: 75000,
    originalPrice: 90000,
    discountPercent: 17,
    rating: 4.6,
    sold: 6000,
    location: 'Jakarta',
    category: 'Makanan',
    isFreeShipping: true,
    isOfficial: true,
  ),
  ProductModel(
    id: '12',
    name: 'Jus avocado negro',
    imageUrl: 'https://picsum.photos/seed/beras/300/300',
    price: 75000,
    originalPrice: 90000,
    discountPercent: 17,
    rating: 4.6,
    sold: 6000,
    location: 'Jakarta',
    category: 'Makanan',
    isFreeShipping: true,
    isOfficial: true,
  ),
  ProductModel(
    id: '13',
    name: 'Jus avocado negro',
    imageUrl: 'https://picsum.photos/seed/beras/300/300',
    price: 75000,
    originalPrice: 90000,
    discountPercent: 17,
    rating: 4.6,
    sold: 6000,
    location: 'Jakarta',
    category: 'Makanan',
    isFreeShipping: true,
    isOfficial: true,
  ),

];

const List<MenuButtonModel> dummyButtons = [
    MenuButtonModel(
      image: 'assets/images/kado.png',
      name: 'Sembako',
    ),
    MenuButtonModel(
      image: 'assets/images/koin.png',
      name: 'Elektronik',
    ),
    MenuButtonModel(
      image: 'assets/images/kado.png',
      name: 'Pakaian',
    ),
    MenuButtonModel(
      image: 'assets/images/koin.png',
      name: 'Makanan',
    ),
    MenuButtonModel(
      image:'assets/images/kado.png', 
      name: 'Mainan'
    ),
    MenuButtonModel(
      image: 'assets/images/koin.png', 
      name: 'Alat Dapur'
    ),
    MenuButtonModel(
      image:'assets/images/kado.png', 
      name: 'Mainan'
    ),
    MenuButtonModel(
      image: 'assets/images/koin.png', 
      name: 'Alat Dapur'
    )

];

const List<FavoriteDummyModel> dummyFavorite = [
    FavoriteDummyModel(
      name: "Kit Rubbing Compound",
      price: 40000,
      discountPercent:25 ,
      originalPrice: 60.000,
      rating: 4.5,
      sold: 3500,
      imageUrl: 'https://picsum.photos/seed/minyak/300/300',
      category: 'Wash and Wax'

    ),
    FavoriteDummyModel(
      name: "Kit Rubbing Compound",
      price: 40000,
      discountPercent:25 ,
      originalPrice: 60.000,
      rating: 4.5,
      sold: 3500,
      imageUrl: 'https://picsum.photos/seed/minyak/300/300',
      category: 'Elektronik Kualitas'

    ),
    FavoriteDummyModel(
      name: "Kit Rubbing Compound",
      price: 40000,
      discountPercent:25 ,
      originalPrice: 60.000,
      rating: 4.5,
      sold: 3500,
      imageUrl: 'https://picsum.photos/seed/minyak/300/300',
      category: 'Minuman Viral'

    ),
    FavoriteDummyModel(
      name: "Kit Rubbing Compound",
      price: 40000,
      discountPercent:25 ,
      originalPrice: 60.000,
      rating: 4.5,
      sold: 3500,
      imageUrl: 'https://picsum.photos/seed/minyak/300/300',
      category: 'Sembako Murah'
    ),
    FavoriteDummyModel(
      name: "Kit Rubbing Compound",
      price: 40000,
      discountPercent:25 ,
      originalPrice: 60.000,
      rating: 4.5,
      sold: 3500,
      imageUrl: 'https://picsum.photos/seed/minyak/300/300',
      category: 'Sembako Murah'
     )
];

const List<String> favoriteCategories = [
  'Lap Chamois',
  'Selotip & Lakban',
  'Oil Mobil',
  'Anak Primers',
  'Alat Mandi',
  'Hoodie',
  'Wash and Wax'

];