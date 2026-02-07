import 'package:flutter/material.dart';
import 'package:hotel_first_flutter_practice/Hotel/Hotel.dart';
import 'package:hotel_first_flutter_practice/HotelCard/HotelCard.dart';
import 'package:hotel_first_flutter_practice/customRow/customRow.dart';
import '../CustomElevatedButton/CustomElevatedButton.dart';

class Home extends StatelessWidget {
  List<Hotel> hotelList = [];
  void addToList() {
    for (int i = 0; i < 1000; i++) {
      hotelList.add(
        Hotel(hotelName: 'name_$i', imageName: 'lib/assets/images/alex.jpg'),
      );
    }
  }

  Home() {
    addToList();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: CustomElevatedButton(
                  name: 'Available Hotels',
                  borderRadius: 16,
                  buttonPadding: 16,
                ),
              ),
              Expanded(
                child: GridView.builder(
                  itemBuilder: (context, index) => HotelCard(
                    name: hotelList[index].hotelName,
                    imageName: hotelList[index].imageName,
                  ),
                  itemCount: hotelList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,childAspectRatio: 1/1.3),
                ),
              )],
          ),
        ),
      ),
    );
  }
}
