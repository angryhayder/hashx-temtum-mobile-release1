import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tourist/common/theme_model.dart';
import 'package:tourist/screens/explore/providers/explore_provider.dart';
import 'package:tourist/screens/explore/widgets/service_card.dart';
import 'package:tourist/widgets/bounce.dart';

import '../../../../utils/constants.dart';
import '../../../../utils/toast_utils.dart';

class ExploreScreen extends StatefulWidget {
  static const routeName = "/explore";

  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();

    // Default: select first service and load models
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final p = context.read<ExploreProvider>();

      // if selectedServiceIndex is null, select first by default
      if (p.selectedServiceIndex == null) {
        p.showServiceDetails(0);
        p.setCurrentPage(1);
        // Assuming index 0 == "shop" (adjust to your mapping if different)
        p.getShops("shop");
      }
      p.getMerchantCount();

      // Also keep the "all" prefetch if you still need it elsewhere
      // p.getShops("all");
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isInitialized) return;

    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    final source = args?['source'];

    // If route source is given, override default selection
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final p = context.read<ExploreProvider>();
      if (source == "wallet-shop") {
        p.showServiceDetails(0);
        p.setCurrentPage(1);
        p.getShops("shop");
      } else if (source == "wallet-restaurant") {
        p.showServiceDetails(1);
        p.setCurrentPage(1);
        p.getShops("restaurant");
      }
    });

    _isInitialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExploreProvider>();

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Fixed heights for the non-scrollable details UI
          const double chipsRowHeight = 92; // avatar row
          final carouselHeight = constraints.maxHeight * 0.28; // ~28% of screen
          const double detailsControlsHeight = 40; // row with arrows & count
          const double detailsLabelPadding = 36; // label + small gaps
          final double detailsSectionHeight =
              carouselHeight + detailsControlsHeight + detailsLabelPadding;

          // Top white section height (chips + details)
          final double topPanelHeight =
              chipsRowHeight + 8 + detailsSectionHeight;

          // If you have a bottom sheet, expose its height via provider.
          // Fallback to a sane default if null.
          const double bottomSheetHeight = 240;

          return Column(
            children: [
              // Top Panel (Chips + Fixed Detail)
              Container(
                height: topPanelHeight + MediaQuery.of(context).viewPadding.top,
                width: double.infinity,
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).viewPadding.top,
                  left: 10,
                  right: 10,
                ),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.black12,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Horizontal selectable services
                    SizedBox(
                      height: chipsRowHeight,
                      child: ListView.builder(
                        itemCount: provider.serviceItems.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(right: 6),
                        itemBuilder: (context, index) {
                          final item = provider.serviceItems[index];
                          final bool isSelected =
                              provider.selectedServiceIndex == index;

                          return GestureDetector(
                            onTap: () {
                              if (index == 0) {
                                provider.showServiceDetails(index);
                                provider.setCurrentPage(1);
                                provider.getShops("shop");
                              } else if (index == 1) {
                                provider.showServiceDetails(index);
                                provider.setCurrentPage(1);
                                provider.getShops("restaurant");
                              } else {
                                ToastUtils.show(
                                  color: Colors.green,
                                  "Feature is not implemented yet",
                                );
                              }
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: isSelected
                                            ? Constants.colorPrimary
                                            : Colors.transparent,
                                        width: 2,
                                      ),
                                    ),
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        CircleAvatar(
                                          radius: isSelected ? 26 : 24,
                                          backgroundColor: item['color'],
                                          child: SvgPicture.asset(item['icon']),
                                        ),
                                        Positioned(
                                          top: -2,
                                          right: -2,
                                          child: Container(
                                            padding: const EdgeInsets.all(5),
                                            decoration: const BoxDecoration(
                                              color: Constants.colorPrimary,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Text(
                                              "${item['count']}",
                                              style: const TextStyle(
                                                color: Constants.colorWhite,
                                                fontSize: 10,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    item['label'],
                                    style: TextStyle(
                                      color: Constants.colorBlack,
                                      fontWeight: isSelected
                                          ? FontWeight.w800
                                          : FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Non-scrollable Service Detail (fixed height)
                    _FixedServiceDetail(carouselHeight: carouselHeight),
                  ],
                ),
              ),

              // Map occupies only the remaining space; markers stay centered
              Expanded(
                child: GoogleMap(
                  initialCameraPosition: const CameraPosition(
                    target: LatLng(36.8065, 10.1815),
                    zoom: 5,
                  ),
                  markers: provider.markers,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  zoomControlsEnabled: false,
                  padding: const EdgeInsets.only(
                    top: 0,
                    // bottom: bottomSheetHeight,
                  ),
                  onMapCreated: (GoogleMapController controller) {
                    provider.mapController = controller;
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FixedServiceDetail extends StatelessWidget {
  final double carouselHeight;
  const _FixedServiceDetail({required this.carouselHeight});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExploreProvider>();
    final themeModel = context.watch<ThemeModel>();

    final bool isFirst = provider.currentCarouselIndex == 0;
    final bool isLast =
        provider.currentCarouselIndex == provider.services.length - 1;

    // If nothing selected (shouldn’t happen with default selection), show a tiny spacer
    if (provider.selectedServiceIndex == null) {
      return const SizedBox(height: 1);
    }

    return SizedBox(
      // label + carousel + control row (heights coordinated in parent)
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text(
          //   provider.serviceItems[provider.selectedServiceIndex!]['label'],
          //   style: themeModel.theme.textTheme.bodyLarge,
          // ),
          const SizedBox(height: 8),

          // Carousel with fixed height
          SizedBox(
            height: carouselHeight,
            child: provider.isLoading
                ? Center(
                    child: SizedBox(
                      height: 100,
                      child: Lottie.asset("assets/images/progress.json"),
                    ),
                  )
                : CarouselSlider(
                    carouselController: provider.carouselController,
                    options: CarouselOptions(
                      onPageChanged: (index, reason) {
                        provider.setCurrentCarouselIndex(index);
                        if (index == provider.services.length - 2) {
                          if (provider.selectedServiceIndex == 0) {
                            provider.setCurrentPage(provider.currentPage + 1);
                            provider.getShops("shop");
                          } else {
                            provider.setCurrentPage(provider.currentPage + 1);
                            provider.getShops("restaurant");
                          }
                        }
                      },
                      initialPage: provider.currentCarouselIndex,
                      enlargeFactor: 0.25,
                      viewportFraction: 0.83,
                      height: carouselHeight,
                      enlargeCenterPage: true,
                      enableInfiniteScroll: false,
                      autoPlay: false,
                    ),
                    items: List.generate(provider.services.length, (index) {
                      final shop = provider.services[index];
                      return ServiceCard(exploreServiceModel: shop);
                    }),
                  ),
          ),

          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Bounce(
                onPressed: () {
                  if (!isFirst) provider.goToPreviousPage();
                },
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: const Color(0XFFFAFAF9),
                  child: Icon(
                    Icons.arrow_back_rounded,
                    size: 20,
                    color: isFirst ? Colors.grey : Colors.black87,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text("${provider.services.length} available"),
              const SizedBox(width: 8),
              Bounce(
                onPressed: () {
                  if (!isLast) provider.goToNextPage();
                },
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: const Color(0XFFFAFAF9),
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    size: 20,
                    color: isLast ? Colors.grey : Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
