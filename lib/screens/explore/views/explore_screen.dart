import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/explore/models/explore_provider.dart';
import 'package:tourist/screens/explore/widgets/service_card.dart';
import 'package:tourist/widgets/bounce.dart';

import '../../../new_layout/utils/constants.dart';

class ExploreScreen extends StatefulWidget {
  static const routeName = "/explore";

  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<ExploreProvider>().setCurrentPage(1);
      context.read<ExploreProvider>()
        ..showServicesList()
        ..getShops("all");
    });
  }

  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments as Map?;
      final source = args?['source'];

      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        if(source=="wallet-shop"){
          context.read<ExploreProvider>().showServiceDetails(0);
          context.read<ExploreProvider>().getShops("shop");
        }else if(source=="wallet-restaurant"){
          context.read<ExploreProvider>().showServiceDetails(1);
          context.read<ExploreProvider>().getShops("restaurant");
        }
      });


      _isInitialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExploreProvider>();
    final themeModel = context.watch<ThemeModel>();

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double bottomSheetFraction =
              provider.currentSection == ExploreSection.serviceDetails
                  ? 0.63
                  : 0.33;

          final double availableHeight =
              constraints.maxHeight * (1 - bottomSheetFraction);
          return Stack(
            children: [
              SizedBox(
                height: availableHeight,
                width: double.infinity,
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: provider.services.isNotEmpty
                        ? const LatLng(36.8065, 10.1815)
                        : const LatLng(36.8065, 10.1815),
                    zoom: 5,
                  ),
                  markers: provider.markers,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  zoomControlsEnabled: false,
                  onMapCreated: (GoogleMapController controller) {
                    provider.mapController = controller;
                  },
                ),
              ),
              // Positioned(
              //   top: 40,
              //   left: 16,
              //   child: Bounce(
              //     onPressed: () {
              //       Navigator.pop(context);
              //     },
              //     child: CircleAvatar(
              //         radius: 20,
              //         backgroundColor: themeModel.secondBackgroundColor,
              //         child: const Icon(Icons.arrow_back, color: Colors.black)),
              //   ),
              // ),
              DraggableScrollableSheet(
                initialChildSize: bottomSheetFraction,
                minChildSize: bottomSheetFraction,
                maxChildSize:
                    provider.currentSection == ExploreSection.serviceDetails
                        ? 0.63
                        : 0.66,
                builder: (context, scrollController) {
                  return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: themeModel.secondBackgroundColor,
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(24)),
                      ),
                      child: Column(
                        children: [
                          Center(
                              child: Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(20)),
                          )),
                          provider.currentSection ==
                                  ExploreSection.serviceDetails
                              ? _buildServiceDetail(
                                  scrollController: scrollController,
                                  context: context)
                              : _buildServiceList(
                                  scrollController: scrollController,
                                  context: context),
                        ],
                      ));
                },
              ),
            ],
          );
        },
      ),
    );
  }
}

Widget _buildServiceItem(
    {required ExploreProvider provider, required int index}) {
  return ListTile(
    contentPadding:
        const EdgeInsets.only(left: 12, right: 20, top: 5, bottom: 5),
    leading: CircleAvatar(
        radius: 28,
        backgroundColor: provider.serviceItems[index]['color'],
        child: SvgPicture.asset(provider.serviceItems[index]['icon'])),
    title: Text(provider.serviceItems[index]['label']),
    subtitle: const Text("20 available"),
    trailing: const Icon(
      Icons.chevron_right,
      size: 24,
    ),
    onTap: () {
      if (index == 0) {
        provider.showServiceDetails(index);
        provider.setCurrentPage(1);
        provider.getShops("shop");
      } else if (index == 1) {
        provider.showServiceDetails(index);
        provider.setCurrentPage(1);
        provider.getShops("restaurant");
      }
    },
  );
}

Widget _buildServiceList(
    {required ScrollController scrollController,
    required BuildContext context}) {
  final provider = context.watch<ExploreProvider>();
  final themeModel = context.watch<ThemeModel>();
  return Expanded(
    child: ListView(
      padding: EdgeInsets.zero,
      controller: scrollController,
      children: [
        const SizedBox(height: 16),
        Text("Available Services", style: themeModel.theme.textTheme.bodyLarge),
        ...List.generate(provider.serviceItems.length,
            (index) => _buildServiceItem(provider: provider, index: index))
      ],
    ),
  );
}

Widget _buildServiceDetail(
    {required ScrollController scrollController,
    required BuildContext context}) {
  final provider = context.watch<ExploreProvider>();
  final themeModel = context.watch<ThemeModel>();
  final isFirst = provider.currentCarouselIndex == 0;
  final isLast = provider.currentCarouselIndex == provider.services.length - 1;
  return Expanded(
    child: ListView(
      controller: scrollController,
      children: [
        if (!provider.isLoading) ...[
          const SizedBox(height: 8),
          Text(provider.serviceItems[provider.selectedServiceIndex!]['label'],
              style: themeModel.theme.textTheme.bodyLarge),
          const SizedBox(height: 8),
          CarouselSlider(
            carouselController: provider.carouselController,
            options: CarouselOptions(
              onPageChanged: (index, reason) {
                provider.setCurrentCarouselIndex(index);
                if(index==provider.services.length-2){
                  if(provider.selectedServiceIndex==0){
                    provider.setCurrentPage(provider.currentPage+1);
                    provider.getShops("shop");
                  }else{
                    provider.setCurrentPage(provider.currentPage+1);
                    provider.getShops("restaurant");
                  }
                }
              },
              initialPage: provider.currentCarouselIndex,
              enlargeFactor: 0.25,
              viewportFraction: 0.83,
              height: MediaQuery.of(context).size.height / 3.2,
              enlargeCenterPage: true,
              enableInfiniteScroll: false,
              autoPlay: false, // Set to true if you want autoplay
            ),
            items: List.generate(provider.services.length, (index) {
              final shop = provider.services[index];
              return ServiceCard(
                exploreServiceModel: shop,
              );
            }),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("${provider.services.length} available"),
              Row(
                children: [
                  Bounce(
                    onPressed: () {
                      if (!isFirst) {
                        provider.goToPreviousPage();
                      }
                    },
                    child: CircleAvatar(
                        radius: 20,
                        backgroundColor: const Color(0XFFFAFAF9),
                        child: Icon(
                          Icons.arrow_back_rounded,
                          size: 20,
                          color: isFirst ? Colors.grey : Colors.black87,
                        )),
                  ),
                  const SizedBox(width: 8),
                  Bounce(
                    onPressed: () {
                      if (!isLast) {
                        provider.goToNextPage();
                      }
                    },
                    child: CircleAvatar(
                        radius: 20,
                        backgroundColor: const Color(0XFFFAFAF9),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          size: 20,
                          color: isLast ? Colors.grey : Colors.black87,
                        )),
                  ),
                ],
              )
            ],
          ),
        ],
        if (provider.isLoading)
          SizedBox(
              height: MediaQuery.of(context).size.height * 0.435,
              child: Center(
                child: SizedBox(
                    height: 100,
                    child: Lottie.asset("assets/images/progress.json")),
              )),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {
            provider.showServicesList();
          },
          style: ElevatedButton.styleFrom(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            backgroundColor: Constants.colorPrimaryDark,
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          child: Text(
            "Reset Filters",
            style: themeModel.theme.textTheme.displaySmall!
                .copyWith(color: Colors.white),
          ),
        ),
        const SizedBox(height: 16),
      ],
    ),
  );
}
