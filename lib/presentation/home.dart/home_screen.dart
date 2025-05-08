import 'package:boilerplate/data/constant/app_assets.dart';
import 'package:boilerplate/data/constant/app_color.dart';
import 'package:boilerplate/data/constant/app_font.dart';
import 'package:boilerplate/injection.dart';
import 'package:boilerplate/presentation/home.dart/bloc/home_bloc.dart';
import 'package:boilerplate/presentation/home.dart/widget/item_grid_menu.dart';
import 'package:boilerplate/presentation/home.dart/widget/item_title_section.dart';
import 'package:boilerplate/presentation/widgets/field/base_text_input.dart';
import 'package:boilerplate/utils/utilities.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeBloc _homeBloc;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _homeBloc = getIt<HomeBloc>();
    // _homeBloc.add(GetProductsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: BlocConsumer<HomeBloc, HomeState>(
        bloc: _homeBloc,
        listener: (context, state) {},
        builder: (context, state) {
          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: const SystemUiOverlayStyle(
              statusBarColor: AppColor.backgroundColor,
              statusBarIconBrightness: Brightness.light,
            ),
            child: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return <Widget>[
                  SliverAppBar(
                    expandedHeight: 650,
                    automaticallyImplyLeading: false,
                    scrolledUnderElevation: 0,
                    title: Container(
                      color: AppColor.backgroundColor,
                    ),
                    titleSpacing: 0,
                    elevation: 0,
                    pinned: true,
                    collapsedHeight: kToolbarHeight * 1.7,
                    backgroundColor: AppColor.backgroundColor,
                    flexibleSpace: sectionSliverAppbar(),
                  ),
                ];
              },
              body: sectionBody(),
            ),
          );
        },
      ),
    );
  }

  Widget sectionBody() {
    return GridView.builder(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: const ItemGridMenu(),
            ));
  }

  FlexibleSpaceBar sectionSliverAppbar() {
    return FlexibleSpaceBar(
      collapseMode: CollapseMode.parallax,
      title: Container(
        color: AppColor.backgroundColor,
        padding: const EdgeInsets.only(bottom: 0, top: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ItemTitleSection(title: "Most Popular", onTap: () {}),
            const SizedBox(height: 10),
            sectionFilterCategory(),
            const SizedBox(height: 16),
          ],
        ),
      ),
      titlePadding: const EdgeInsets.only(top: 16),
      expandedTitleScale: 1,
      background: sectionTop(),
    );
  }

  SizedBox sectionFilterCategory() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: 10,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(
                right: index == 9 ? 16 : 10, left: index == 0 ? 16 : 0),
            width: 100,
            color: Colors.amber,
          );
        },
      ),
    );
  }

  Column sectionTop() {
    return Column(
      children: [
        const SizedBox(height: 50),
        topHeader(),
        const SizedBox(height: 18),
        boxSearch(),
        const SizedBox(height: 18),
        ItemTitleSection(title: "Special Offer", onTap: () {}),
        const SizedBox(height: 10),
        sliderImage(),
        const SizedBox(height: 24),
        gridMenu(),
      ],
    );
  }

  Padding gridMenu() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        shrinkWrap: true,
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        padding: const EdgeInsets.all(0),
        physics: const NeverScrollableScrollPhysics(),
        children: List.generate(
          8,
          (index) => const ItemGridMenu(),
        ),
      ),
    );
  }

  Widget sliderImage() {
    return Stack(
      children: [
        CarouselSlider(
          items: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.green,
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.red,
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.lightBlue,
              ),
            ),
          ],
          options: CarouselOptions(
            height: 150.0,
            aspectRatio: 16 / 9,
            viewportFraction: 1,
            initialPage: 0,
            enableInfiniteScroll: true,
            reverse: false,
            autoPlay: true,
            autoPlayInterval: const Duration(milliseconds: 6000),
            autoPlayAnimationDuration: const Duration(milliseconds: 400),
            autoPlayCurve: Curves.fastOutSlowIn,
            enlargeCenterPage: true,
            scrollDirection: Axis.horizontal,
            onPageChanged: (index, reason) {
              _homeBloc.add(CarouselIndexChangeEvent(index));
            },
          ),
        ),

        //indicator
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: BlocBuilder<HomeBloc, HomeState>(
            bloc: _homeBloc,
            builder: (context, state) {
              return Container(
                alignment: Alignment.center,
                height: 8,
                margin: const EdgeInsets.only(bottom: 12),
                width: 144,
                child: ListView.builder(
                  itemCount: 3,
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return Container(
                      //next dibikin animasi smooth indicator
                      width: 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4.0),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: (Colors.white).withValues(
                            alpha:
                                state.curentIndexCarousel == index ? 1 : 0.6),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Padding boxSearch() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: BaseTextInput(
        textFieldController: _searchController,
        label: "search",
        prefixIcon: Icons.search,
        showIconPrefix: true,
        showIconSuffix: true,
        suffixIcon: Icons.filter_list,
      ),
    );
  }

  Widget topHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          Container(
            padding: const EdgeInsets.all(0),
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: Image.asset(AppAssets.avatar).image,
                fit: BoxFit.cover,
              ),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${AppUtils.greeting()} 👋",
                  style: AppFont.text13Normal,
                ),
                Text(
                  "Ucup",
                  style: AppFont.text15Bold,
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {},
            child: LottieBuilder.asset(
              AppAssets.icNotification,
              repeat: false,
              height: 28,
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: () {},
            child: SvgPicture.asset(
              AppAssets.likeIcon,
              height: 20,
            ).animate().shake(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.bounceIn,
                  offset: const Offset(-3, 0),
                ),
          ),
        ],
      ),
    );
  }
}
