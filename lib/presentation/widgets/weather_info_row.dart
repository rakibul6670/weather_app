import 'package:flutter/material.dart';

class WeatherInfoRow extends StatelessWidget {
  final double tempC;
  final double windKPH;
  final int humidity;

  const WeatherInfoRow({
    super.key,
    required this.tempC,
    required this.windKPH,
    required this.humidity,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        //-================================= Temperature ========================
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //--------------------- title -----------------
            Text(
              "Temp",
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Colors.white54,
              ),
            ),
            SizedBox(height: 5,),
            //------------- Temperature --
            Text("$tempC \u00B0 C",style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: Colors.white,

            ),),

          ],
        ),

        //============================ Wind ========================
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //--------------- title ------------
            Text(
              "Wind",
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Colors.white54,
              ),
            ),
            SizedBox(height: 5,),
            //------------- Wind km per hour-------
            Text("$windKPH Km/h",style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: Colors.white,

            ),),
          ],
        ),

        //======================== Humidity ===========================
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Humidity",
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Colors.white54,
              ),
            ),
            SizedBox(height: 5,),
            Text("$humidity%",style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: Colors.white,

            ),),
          ],
        ),
      ],
    );
  }
}
