import 'package:flutter/material.dart';
import 'package:space/core/colors.dart';
import 'package:space/screens/models/planet_model.dart';
import 'package:space/screens/planet_details.dart';

import '../../core/widgets/custom_buttons.dart';

class Home extends StatefulWidget {
  static const String route = "Home";

  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

int CurrentIndex = 0;
PageController controller = PageController();

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/background.png"),
          fit: .cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text("Explore", style: AppFonts.appBar24b),
          centerTitle: true,
        ),
        body: Padding(
          padding: .only(left: 16, right: 16, top: 24, bottom: 16),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Padding(
                padding: .symmetric(horizontal: 4),
                child: Text("Which planet", style: AppFonts.appBar24b),
              ),
              Padding(
                padding: .symmetric(horizontal: 4),
                child: Text(
                  "would you like to explore",
                  style: AppFonts.appBar24b,
                ),
              ),
              SizedBox(height: size.height * .03),
              Expanded(
                child: PageView.builder(
                  controller: controller,
                  onPageChanged: (index) {
                    setState(() {
                      CurrentIndex = index;
                    });
                  },
                  itemCount: PlanetModel.planets.length,
                  itemBuilder: (_, index) => Image.asset(
                    "assets/images/${PlanetModel.planets[index].pngImage}",
                  ),
                ),
              ),
              SizedBox(height: size.height * .03),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.orange,
                      shape: .circle,
                    ),
                    child: IconButton(
                      onPressed: () {
                        previousPlanet();
                      },
                      icon: Icon(Icons.arrow_back),
                    ),
                  ),
                  Text(
                    PlanetModel.planets[CurrentIndex].name,
                    style: AppFonts.appBar24b,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.orange,
                      shape: .circle,
                    ),
                    child: IconButton(
                      onPressed: () {
                        nextPlanet();
                      },
                      icon: Icon(Icons.arrow_forward),
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.15),
              CustomButton(
                label: "Explore ${PlanetModel.planets[CurrentIndex].name}",
                onpress: () {
                  Navigator.pushNamed(
                    context,
                    PlanetDetails.route,
                    arguments:PlanetModel.planets[CurrentIndex]

                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void nextPlanet() {
    if(CurrentIndex == PlanetModel.planets.length -1)
      return;
    controller.nextPage(
      duration: Duration(milliseconds: 500),
      curve: Curves.easeIn,
    );
  }
  void previousPlanet() {
    if(CurrentIndex ==0){
      return;
    }
    controller.previousPage(
      duration: Duration(milliseconds: 500),
      curve: Curves.easeIn,
    );
  }
}
