import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/business/provider/weather_provider.dart';
import 'package:weather_app/presentation/screens/view_details_screen.dart';

class HourlyWeatherSection extends StatelessWidget {
  final WeatherProvider provider;
  const HourlyWeatherSection({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //---------- Section title -----------
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //------------- tody ------
            Text(
              "Today",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ViewDetailsScreen(provider: provider),
                  ),
                );
              },
              child: Text(
                "View Full Report",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.blue,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 20),

        //----------------- Time temperature and icon ------------
        SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: provider.forecastDayList[0].hour.length,
            itemBuilder: (context, index) {
              final hour = provider.forecastDayList[0].hour[index];
              DateTime time = DateTime.parse(hour["time"]);
              final formatedTime = DateFormat("HH:MM a").format(time);
              return Column(
                children: [
                  Image.network(
                    hour["condition"]["icon"],
                    height: 50,
                    width: 50,
                    //fit: BoxFit.cover,
                  ),

                  //--------------- time ----------
                  Text(formatedTime),

                  //--------------- temperature C -------------
                  Text(
                    "${hour["temp_c"]} \u00B0 C",
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(width: 10);
            },
          ),
        ),
      ],
    );
  }
}
