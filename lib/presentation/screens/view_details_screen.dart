import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/business/provider/theme_provider.dart';
import 'package:weather_app/business/provider/weather_provider.dart';
import 'package:weather_app/presentation/views/day_weather_section.dart';
import 'package:weather_app/presentation/widgets/weather_info_row.dart';

class ViewDetailsScreen extends StatelessWidget {
  const ViewDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final Size screenSize = MediaQuery.of(context).size;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      //----------------------- Body Section ---------------------
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Consumer<WeatherProvider>(
            builder: (context, provider, child) {
              //----------------- forecast day 1 ----------
              final day = provider.forecastDayList[1].day;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30),
                  //========================= Back button and Setting icon ===================
                  Consumer<ThemeProvider>(
                    builder: (context,provider,child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Icon(Icons.arrow_back_ios_new,),
                          Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                                color: provider.isDarkTheme? Color(0xff04132B) : Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12, // soft shadow
                                  spreadRadius: 0,
                                  blurRadius: 8,
                                  offset: Offset(0, 2),
                                ),

                                BoxShadow(
                                  color: Colors.white12,
                                  spreadRadius: 0,
                                  blurRadius: 4,
                                  offset: Offset(0, 0),
                                ),
                              ]
                            ),
                            child: IconButton(
                              onPressed: () => Navigator.pop(context),
                              style: IconButton.styleFrom(

                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              icon: Icon(Icons.arrow_back_ios_new),
                            ),
                          ),
                          Icon(Icons.settings),
                        ],
                      );
                    }
                  ),

                  //-----------------------------
                  SizedBox(height: 50),

                  //---------------- Tomorrow weather details---------
                  SizedBox(
                    height: screenSize.height * .30,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Image.network(
                            day["condition"]["icon"],
                            fit: BoxFit.cover,
                          ),
                        ),
                        //----------------- Temperature, Day , title -------------
                        SizedBox(
                          width: screenSize.width * .40,
                          child: Column(
                            children: [
                              Text("Tomorrow",style: textTheme.headlineSmall,),
                              Text(day["condition"]["text"],style: textTheme.titleSmall,),
                              Text("${day["avgtemp_c"]} \u00B0 C",style: textTheme.displaySmall,),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  //----------- space ---------
                  SizedBox(height: 20),

                  //-------------------- Tomorrow Temp ,Wind, Humidity row --------
                  WeatherInfoRow(
                    tempC: day["avgtemp_c"],
                    windKPH: day["maxwind_kph"],
                    humidity: day["avghumidity"],
                  ),
                  SizedBox(height: 20),
                  //-------------- 7 Day Weather -----------------------------
                  Text("In 7 Days",style: textTheme.titleMedium,),
                  SizedBox(height: 20),

                  DayWeatherSection(provider: provider,),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

// class DayWeatherInfoRow extends StatelessWidget {
//   const DayWeatherInfoRow({
//     super.key,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return
//   }
// }
