import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
class LocationProvider extends ChangeNotifier{

  String latitude = "";
  String longitude = "";

  //======================= Get Location ==================
  Future<void> getLocation()async{
    try{
      Position position = await determinePosition();

      latitude = position.latitude.toString();
      longitude = position.longitude.toString();

    }
    catch(e){
      throw e.toString();
    }

  }

 //======================= Position nirnoy kora kothay ache ---------
  Future<Position> determinePosition() async{
    try{

      bool servicedEnabled ;
      LocationPermission permission;

      //----------- location on off check ----
      servicedEnabled = await Geolocator.isLocationServiceEnabled();

      //---------- location allow diche na ki check
      permission = await Geolocator.checkPermission();

      if(permission == LocationPermission.denied){
        //-------------- permission na dile aber request pathow ------
        permission = await Geolocator.requestPermission();
        if(permission == LocationPermission.denied){
          return Future.error("Location permission denied");
        }
      }

      permission = await Geolocator.checkPermission();
      if(permission == LocationPermission.deniedForever){
        //---------- location permission block kore dile e message dekhabe
        return Future.error("Location permission denied forever");
      }

      return Geolocator.getCurrentPosition();


    }
    catch(e){
      throw e.toString();
    }

  }



}
