import 'dart:async';
import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:first_app/home_screen.dart';
import 'package:flutter/material.dart';

import 'onboard_view.dart';
import 'onboarding_data.dart';

class Home extends StatefulWidget {
  Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<OnboardingData> onboardingData = [
    OnboardingData(
      imagePath: 'assets/images/onboarding1.png',
      title: 'Welcome to MyApp',
      description: 'Discover new features and functionalities.',
    ),
    OnboardingData(
      imagePath: 'assets/images/onboarding2.png',
      title: 'Stay Connected',
      description: 'Connect with people around the world.',
    ),
    OnboardingData(
      imagePath: 'assets/images/onboarding3.png',
      title: 'Achieve More',
      description: 'Boost your productivity with our tools.',
    ),
  ];

  CarouselSliderController buttonCarouselController =
      CarouselSliderController();

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: CarouselSlider(
              options: CarouselOptions(
                viewportFraction: 1,

                height: double.infinity,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _currentIndex = index;

                    });
                }
              ),

              items: onboardingData.map((i) {
                return sliderRow(i);
              }).toList(),
            ),
          ),
          InkWell(
            onTap: (){},
            child: Container(),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              // 0xff5B9EE1

              children: [Expanded(child: dotesRow()), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Color(0xff5B9EE1)), onPressed: (){}, child: Text("Get Started"))],),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              // 0xff5B9EE1

              children: [Expanded(child: dotesRow()), ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Color(0xff5B9EE1)), onPressed: (){}, child: Text("Get Started"))],),
          ),
          SizedBox(height: 30,)
        ],
      ),
    );
  }

  Widget sliderRow(OnboardingData onboardingData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Image.asset(onboardingData.imagePath)),
        SizedBox(height: 20),
        Text(onboardingData.title, style: TextStyle(fontSize: 40)),
        SizedBox(height: 20),
        Text(
          onboardingData.description,
          style: TextStyle(color: Color(0XFF707B81)),
        ),
        SizedBox(height: 20),
      ],
    );
  }

  Widget dotesRow() {
    return Row(
      children: List.generate(onboardingData.length, (index) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 4),
          width: _currentIndex == index ? 35 : 8,
          height: 5,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            color: _currentIndex == index
                ? Color(0xff5B9EE1)
                : Color(0xffE5EEF7),
          ),
        );
      }),
    );
  }
}
