import 'package:flutter/material.dart';

class HotelListPage extends StatelessWidget {
  const HotelListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF0057D9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Xung quanh vị trí hiện tại',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: const [
          FilterBar(),
          SizedBox(height: 8),
          HotelCard(
            imageUrl: 'https://images.unsplash.com/photo-1455587734955-081b22074882?w=400',
            title: 'aNhill Boutique',
            breakfast: 'Bao bữa sáng',
            rating: 9.5,
            reviews: 95,
            location: 'Huế · Cách bạn 0,6km',
            details: '1 suite riêng tư · 1 giường',
            price: 'US\$109',
            note: 'Đã bao gồm thuế và phí',
          ),
          HotelCard(
            imageUrl: 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=400',
            title: 'An Nam Hue Boutique',
            breakfast: 'Bao bữa sáng',
            rating: 9.2,
            reviews: 34,
            location: 'Cư Chinh · Cách bạn 0,9km',
            details: '1 phòng khách sạn · 1 giường',
            price: 'US\$20',
            note: 'Đã bao gồm thuế và phí',
          ),
          HotelCard(
            imageUrl: 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=400',
            title: 'Huế Jade Hill Villa',
            breakfast: 'Bao bữa sáng',
            rating: 8.0,
            reviews: 1,
            location: 'Cư Chinh · Cách bạn 1,3km',
            details: '1 biệt thự nguyên căn · 1.000 m² · 4 giường · 3 phòng ngủ',
            price: 'US\$285',
            note: 'Đã bao gồm thuế và phí',
            extraNote: 'Chỉ còn 1 căn với giá này trên Booking.com\nKhông cần thanh toán trước',
          ),
          HotelCard(
            imageUrl: 'https://images.unsplash.com/photo-1584132967334-10e028bd69f7?w=400',
            title: 'Êm Villa',
            breakfast: 'Bao bữa sáng',
            rating: 9.0,
            reviews: 45,
            location: 'Huế · Cách bạn 1,0km',
            details: '1 phòng khách sạn · 1 giường đôi',
            price: 'US\$99',
            note: 'Đã bao gồm thuế và phí',
          ),
        ],
      ),
    );
  }
}

class FilterBar extends StatelessWidget {
  const FilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[200],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: const [
              Icon(Icons.sort, color: Colors.black54, size: 20),
              SizedBox(width: 4),
              Text('Sắp xếp', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
            ],
          ),
          Row(
            children: const [
              Icon(Icons.tune, color: Colors.black54, size: 20),
              SizedBox(width: 4),
              Text('Lọc', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
            ],
          ),
          Row(
            children: const [
              Icon(Icons.map_outlined, color: Colors.black54, size: 20),
              SizedBox(width: 4),
              Text('Bản đồ', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }
}

class HotelCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String breakfast;
  final double rating;
  final int reviews;
  final String location;
  final String details;
  final String price;
  final String note;
  final String? extraNote;

  const HotelCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.breakfast,
    required this.rating,
    required this.reviews,
    required this.location,
    required this.details,
    required this.price,
    required this.note,
    this.extraNote,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              bottomLeft: Radius.circular(12),
            ),
            child: Stack(
              children: [
                Image.network(
                  imageUrl,
                  width: 140,
                  height: 160,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 140,
                      height: 160,
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.hotel, size: 40, color: Colors.grey),
                    );
                  },
                ),
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      breakfast,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          rating.toString(),
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Xuất sắc · $reviews đánh giá',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    location,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    details,
                    style: const TextStyle(color: Colors.black, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    price,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    note,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  if (extraNote != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        extraNote!,
                        style: const TextStyle(color: Colors.red, fontSize: 12, height: 1.3),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}