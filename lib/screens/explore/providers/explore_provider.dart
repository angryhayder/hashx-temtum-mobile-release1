import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tourist/models/explore/explore_service_model.dart';
import 'package:tourist/services/explore_service.dart';

import '../../../utils/assets.dart';

enum ExploreSection {
  servicesList,
  serviceDetails,
}

enum ServiceType {
  shops,
  hotels,
  transportation,
  restaurant,
  safariGuide,
  variousServices,
}

class ExploreProvider extends ChangeNotifier {
  final _shopService = GetIt.I.get<ExploreService>();
  bool _isLoading=false;
  GoogleMapController? mapController;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  List<ExploreServiceModel> services=[];
  final CarouselSliderController carouselController = CarouselSliderController();
  int _currentCarouselIndex = 0;
  int get currentCarouselIndex => _currentCarouselIndex;
  void setCurrentCarouselIndex(int index) {
    _currentCarouselIndex = index;
    mapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(services[index].latitude, services[index].longitude,),
            zoom: 5,
          ),
        )
    );

    notifyListeners();
  }
  void goToPreviousPage() {
    if (_currentCarouselIndex > 0) {
      _currentCarouselIndex--;
      carouselController.previousPage();
      notifyListeners();
    }
  }

  void goToNextPage() {
    if (_currentCarouselIndex < services.length - 1) {
      _currentCarouselIndex++;
      carouselController.nextPage();
      notifyListeners();
    }
  }
  final List<Map<String, dynamic>> serviceItems = [
    {
      "icon": Assets.kShopsIcon,
      "label": "Shops",
      "color": const Color.fromRGBO(52, 122, 240, 0.24),
      "type": ServiceType.shops
    },
    {
      "icon": Assets.kRestaurantIcon,
      "label": "Restaurants",
      "color": const Color.fromRGBO(52, 240, 162, 0.24),
      "type": ServiceType.restaurant
    },
    {
      "icon": Assets.kHotelsIcon,
      "label": "Hotels",
      "color": const Color.fromRGBO(140, 52, 240, 0.24),
      "type": ServiceType.hotels

    },
    {
      "icon": Assets.kTransportationIcon,
      "label": "Transportation",
      "color": const Color.fromRGBO(209, 240, 52, 0.24),
      "type": ServiceType.transportation

    },
    {
      "icon": Assets.kSafariIcon,
      "label": "Safari Guide",
      "color": const Color.fromRGBO(240, 152, 52, 0.24),
      "type": ServiceType.safariGuide
    },
    {
      "icon": Assets.kServicesIcon,
      "label": "Various Services",
      "color": const Color.fromRGBO(240, 52, 55, 0.24),
      "type": ServiceType.variousServices
    },
  ];
  ExploreSection _currentSection = ExploreSection.servicesList;

  ExploreSection get currentSection => _currentSection;


  int? _selectedServiceIndex;
  int? get selectedServiceIndex => _selectedServiceIndex;

  int _currentPage=1;
  int get currentPage=>_currentPage;

  void setCurrentPage(int page){
    _currentPage=page;
    notifyListeners();
  }

  void showServiceDetails(int index) {
    _selectedServiceIndex = index;
    _currentSection = ExploreSection.serviceDetails;
    notifyListeners();
  }

  void showServicesList() {
    _selectedServiceIndex = null;
    _currentSection = ExploreSection.servicesList;
    notifyListeners();
  }

  Future<void> getShops(String type)async{
    try{

      if(currentPage==1){
        isLoading=true;
        services=[];
        services = await _shopService.getShops(type);
      }else{
        services.addAll(await _shopService.getShops(type));
      }

      if(services.isNotEmpty) {
        print(services[0].latitude);
        print(services[0].longitude);
        mapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(services[0].latitude, services[0].longitude,),
            zoom: 5,
          ),
        ),
      );
      }
    }catch(e){
      debugPrint(e.toString());
    }finally{
      isLoading=false;
      notifyListeners();
    }
  }

  Set<Marker> get markers {
    return services.map((service) {
      return Marker(
        onTap: () {
          int index= services.indexWhere((element) => element.id==service.id);
          setCurrentCarouselIndex(index);
          carouselController.animateToPage(index);
        },
        markerId: MarkerId(service.id.toString()),
        position: LatLng(service.latitude, service.longitude),
        infoWindow: InfoWindow(title: service.address1),
      );
    }).toSet();
  }
}
