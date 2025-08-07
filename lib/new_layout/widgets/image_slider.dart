import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:tourist/new_layout/utils/constants.dart';
import 'package:tourist/new_layout/widgets/rounded_icon_button.dart';

class CustomImageCarousel extends StatefulWidget {
  final List<String> imageUrls;
  const CustomImageCarousel({super.key, required this.imageUrls});

  @override
  State<CustomImageCarousel> createState() => _CustomImageCarouselState();
}

class _CustomImageCarouselState extends State<CustomImageCarousel> {
  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CarouselSlider.builder(
          itemCount: widget.imageUrls.length,
          carouselController: _controller,
          options: CarouselOptions(
            height: MediaQuery.of(context).size.height * 0.3,
            viewportFraction: 1.0,
            enableInfiniteScroll: true,
            autoPlay: true,
            onPageChanged: (index, reason) {
              setState(() {
                _current = index;
              });
            },
          ),
          itemBuilder: (context, index, realIndex) {
            return ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              child: CachedNetworkImage(
                imageUrl: widget.imageUrls[index],
                fit: BoxFit.cover,
                width: double.infinity,
                placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            );
          },
        ),
        Positioned(
          top: 0,
          bottom: 0,
          left: 8,
          child: RoundedIconButton(
            const Icon(Icons.arrow_back_ios_outlined, color: Constants.colorBlack),
                () => _controller.previousPage(),
          ),
        ),
        Positioned(
          top: 0,
          bottom: 0,
          right: 8,
          child: RoundedIconButton(
            const Icon(Icons.arrow_forward_ios_outlined, color: Constants.colorBlack),
                () => _controller.nextPage(),
          ),
        ),
      ],
    );
  }
}
