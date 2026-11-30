import 'package:flutter/material.dart';
import 'package:space/screens/models/planet_model.dart';

import '../core/colors.dart';

class PlanetDetails extends StatelessWidget {
  static const String route = "planetDetails";
  PlanetDetails({super.key});
  PlanetModel? planet;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    planet ??= ModalRoute.of(context)?.settings.arguments as PlanetModel;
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
          leading: GestureDetector(
            onTap: (){
              Navigator.pop(context);
            },
            child: Container(
              decoration: BoxDecoration(color: AppColors.orange, shape: .circle),
              child: Icon(Icons.arrow_back, color: AppColors.white),
            ),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: .all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                FittedBox(
                  fit: .scaleDown,
                  child: Text(planet?.title ?? "", style: AppFonts.appBar24b),
                ),
                SizedBox(height: 9),
                Image.asset("assets/images/${planet?.pngImage}"),
                SizedBox(height: size.height * .02),
                Text("About", style: AppFonts.appBar24b),
                SizedBox(height: 9),
                Text(planet?.about ?? "", style: AppFonts.body16),
                SizedBox(height: 15),
                if (planet?.name.toLowerCase() != "sun") ...[
                  Text(
                    "Distance from Sun (km) : ${planet?.distanceFromSunKm}",
                    style: AppFonts.body16.copyWith(fontWeight: .bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Length of Day(hours) : ${planet?.lengthOfDayHours}",
                    style: AppFonts.body16.copyWith(fontWeight: .bold),
                  ),
                  SizedBox(height: 5),

                  Text(
                    "Orbital Period (Earth years) : ${planet?.orbitalPeriodEarthYears}",
                    style: AppFonts.body16.copyWith(fontWeight: .bold),
                  ),
                ],
                SizedBox(height: 15),
                Text(
                  "Radius (km) : ${planet?.radiusKm}",
                  style: AppFonts.body16.copyWith(fontWeight: .bold),
                ),
                SizedBox(height: 5),
                Text(
                  "Mass (kg) : ${planet?.massKg}",
                  style: AppFonts.body16.copyWith(fontWeight: .bold),
                ),
                SizedBox(height: 5),
                Text(
                  "Gravity (m/s²) : ${planet?.gravityMs2}",
                  style: AppFonts.body16.copyWith(fontWeight: .bold),
                ),
                SizedBox(height: 5),
                Text(
                  "Surface Area (km²) : ${planet?.surfaceAreaKm2}",
                  style: AppFonts.body16.copyWith(fontWeight: .bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
