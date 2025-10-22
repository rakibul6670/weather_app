import 'package:flutter/material.dart';
import 'package:weather_app/business/provider/weather_provider.dart';

class ViewDetailsScreen extends StatelessWidget {
  final WeatherProvider provider;

  const ViewDetailsScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    return Scaffold(

      //----------------------- Body Section ---------------------
      body: SafeArea(child:
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 30,),
            //========================= Back button and Setting icon ===================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.arrow_back_ios_new,),
                Icon(Icons.settings,),
              ],
            ),
            //-----------------------------

            SizedBox(height: 50,),

            SizedBox(
              height: screenSize.height * .30,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Image.network(
                        provider.forecastDayList[1].day["condition"]["icon"],
                        fit: BoxFit.cover,

                    ),
                  ),
                  //----------------- Temperature, Day , title -------------
                  SizedBox(
                    width: screenSize.width * .30,
                    child: Column(
                      children: [
                        Text("Tomorrow"),
                        Text(provider.forecastDayList[1].date),
                        Text("28"),
                      ],
                    ),
                  )

                ],
              ),
            )



          ],
        ),
      )),
    );
  }
}
