import 'package:wine_bubbles_now/data/models/wine_farm.dart';
import 'package:wine_bubbles_now/features/wines/wines.dart';




final List<WineFarm> mockWineFarms = [
  WineFarm(
    id: 1,
    name: 'Stellenbosch Hills',
    description:
    'Stellenbosch Hills is known for its award-winning reds and breathtaking mountain views.',
    location: 'Stellenbosch, Western Cape, South Africa',
    videoUrl: 'https://example.com/videos/stellenbosch.mp4',
    imageUrl: 'https://stellenbosch-hills.co.za/wp-content/uploads/2024/05/Stellenbosch-Hills-Logo-White-text-600.png',
    wines: mockWines.where((wine) => wine.category == 'Dinner').toList(),
  ),
  WineFarm(
    id: 2,
    name: 'Tokara Wine Estate',
    description:
    'Modern winery on a hilltop with vineyard views, tastings & an art gallery, plus a chic restaurant.',
    location: 'Helshoogte Rd, Stellenbosch, Cape Town, 7600',
    videoUrl: 'https://www.tokara.com/wp-content/uploads/2022/07/Tokara-Video-1-Compressed.mp4#t=1',
    imageUrl: 'https://lh3.googleusercontent.com/gps-cs-s/AC9h4npbQkdiv-wUDlQWmWChorc1s2bVi3NAzVRIcHRHZGkB40Hb_ewXsYUYJ4YxbJujGSYoSSeUUXYBGTLOMpUhLXo88GymuzgPyt7ZGdAYcw5jmBmT5NI4zTg2gpk5Tmevz1uFSrl77g=w520-h350-n-k-no',
    wines: mockWines.where((wine) => wine.category == 'Lunch').toList(),
  ),
  WineFarm(
    id: 3,
    name: 'Sunset Valley Wines',
    description:
    'Sunset Valley offers vibrant wines perfect for brunch and scenic views.',
    location: 'Paarl, Western Cape, South Africa',
    videoUrl: null,
    imageUrl: 'https://cdn.shopify.com/s/files/1/1122/6162/files/Cellar_VnyrdsGall07.jpg?278768534674473346',
    wines: mockWines.where((wine) => wine.category == 'Breakfast').toList(),
  ),

];
