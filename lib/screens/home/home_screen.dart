import 'package:flutter/material.dart';

import '../../core/locale/bilingual.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/app_assets.dart';
import '../../data/fake_data.dart';
import '../../l10n/app_localizations.dart';
import '../../models/listing_enums.dart';
import '../../models/property_listing.dart';
import '../../widgets/common/horizontal_card_list.dart';
import '../../widgets/common/offer_filter_tabs.dart';
import '../../widgets/common/section_header.dart';
import '../../widgets/home/app_header.dart';
import '../../widgets/home/home_bottom_nav.dart';
import '../../widgets/home/home_drawer.dart';
import '../../widgets/home/home_search_bar.dart';
import '../../widgets/home/promo_carousel.dart';
import '../../widgets/property/city_card.dart';
import '../../widgets/property/news_card.dart';
import '../../widgets/property/project_card.dart';
import '../../widgets/property/property_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCityId = 'city-cairo';
  int _navIndex = 0;

  ListingOffer? _featuredFilter;
  ListingOffer? _apartmentFilter;
  ListingOffer? _villaFilter;
  ListingOffer? _duplexFilter;

  List<PropertyListing> _applyFilter(
    List<PropertyListing> source,
    ListingOffer? filter,
  ) {
    if (filter == null) return source;
    return source.where((listing) => listing.offer == filter).toList();
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(context).comingSoonWithFeature(feature),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final featured = _applyFilter(FakeData.featuredProperties, _featuredFilter);
    final apartments = _applyFilter(
      FakeData.latestApartments,
      _apartmentFilter,
    );
    final villas = _applyFilter(FakeData.latestVillas, _villaFilter);
    final duplexes = _applyFilter(FakeData.latestDuplexes, _duplexFilter);
    final selectedCityName = FakeData.cityById(_selectedCityId).name
        .of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const HomeDrawer(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: AppColors.surface,
        elevation: 2,
        onPressed: () => _showComingSoon(t.actionAddListing),
        child: Container(
          margin: const EdgeInsets.all(2.0),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.projectTag,
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(AppImages.homePage),
          ),
        ),
      ),
      bottomNavigationBar: HomeBottomNav(
        currentIndex: _navIndex,
        onTap: (index) => setState(() => _navIndex = index),
      ),
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async =>
              Future.delayed(const Duration(milliseconds: 600)),
          child: ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              const SizedBox(height: 20),
              Image.asset(AppImages.logo, width: 24, height: 20),
              const SizedBox(height: 10),
              AppHeader(
                selectedCityId: _selectedCityId,
                cities: FakeData.cities,
                onCityChanged: (cityId) =>
                    setState(() => _selectedCityId = cityId),
              ),
              const HomeSearchBar(),
              const SizedBox(height: 16),
              PromoCarousel(banners: FakeData.heroBanners),
              const SizedBox(height: 22),

              SectionHeader(
                title: t.featuredPropertiesInCity(selectedCityName),
                onViewAll: () => _showComingSoon(t.actionAllFeatured),
              ),
              OfferFilterTabs(
                value: _featuredFilter,
                onChanged: (value) => setState(() => _featuredFilter = value),
              ),
              const SizedBox(height: 10),
              HorizontalCardList(
                itemCount: featured.length,
                itemBuilder: (context, index) =>
                    PropertyCard(listing: featured[index]),
              ),
              const SizedBox(height: 22),

              SectionHeader(
                title: t.topProjectsTitle,
                onViewAll: () => _showComingSoon(t.actionAllProjects),
              ),
              const SizedBox(height: 10),
              HorizontalCardList(
                itemCount: FakeData.projects.length,
                itemBuilder: (context, index) =>
                    ProjectCard(project: FakeData.projects[index]),
              ),
              const SizedBox(height: 22),

              SectionHeader(title: t.searchByCityTitle),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: FakeData.cities.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.95,
                  ),
                  itemBuilder: (context, index) =>
                      CityCard(city: FakeData.cities[index]),
                ),
              ),
              const SizedBox(height: 22),

              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal: 16),
              //   child: SizedBox(
              //     height: 140,
              //     child: PromoBannerSlide(banner: FakeData.officeBanner),
              //   ),
              // ),
              // const SizedBox(height: 22),
              SectionHeader(
                title: t.latestApartmentsTitle,
                onViewAll: () => _showComingSoon(t.actionAllApartments),
              ),
              OfferFilterTabs(
                value: _apartmentFilter,
                onChanged: (value) => setState(() => _apartmentFilter = value),
              ),
              const SizedBox(height: 10),
              HorizontalCardList(
                itemCount: apartments.length,
                itemBuilder: (context, index) =>
                    PropertyCard(listing: apartments[index]),
              ),
              const SizedBox(height: 22),

              SectionHeader(
                title: t.latestVillasTitle,
                onViewAll: () => _showComingSoon(t.actionAllVillas),
              ),
              OfferFilterTabs(
                value: _villaFilter,
                onChanged: (value) => setState(() => _villaFilter = value),
              ),
              const SizedBox(height: 10),
              HorizontalCardList(
                itemCount: villas.length,
                itemBuilder: (context, index) =>
                    PropertyCard(listing: villas[index]),
              ),
              const SizedBox(height: 22),

              SectionHeader(
                title: t.latestDuplexesTitle,
                onViewAll: () => _showComingSoon(t.actionAllDuplexes),
              ),
              OfferFilterTabs(
                value: _duplexFilter,
                onChanged: (value) => setState(() => _duplexFilter = value),
              ),
              const SizedBox(height: 10),
              HorizontalCardList(
                itemCount: duplexes.length,
                itemBuilder: (context, index) =>
                    PropertyCard(listing: duplexes[index]),
              ),
              const SizedBox(height: 22),

              SectionHeader(
                title: t.topNewsTitle,
                onViewAll: () => _showComingSoon(t.actionAllNews),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: FakeData.news.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.78,
                  ),
                  itemBuilder: (context, index) =>
                      NewsCard(article: FakeData.news[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
