class OnBoardingData {
  final String image;
  final String titleDecription;
  final String subTitleDecription;

  const OnBoardingData({
    required this.image,
    required this.titleDecription,
    required this.subTitleDecription,
  });
}

const List<OnBoardingData> onBoardingDataList = [
  OnBoardingData(
    image: 'assets/images/on_boarding_1.png',
    titleDecription: '🛍️ تسوق بسهولة من مكان واحد',
    subTitleDecription:
        'استعرض آلاف المنتجات من مختلف المتاجر والفئات، وابحث عن كل ما تحتاجه بسرعة وسهولة.',
  ),
  OnBoardingData(
    image: 'assets/images/on_boarding_2.png',
    titleDecription: '🔥 أفضل العروض بين يديك',
    subTitleDecription:
        'احصل على أحدث الخصومات والعروض الحصرية، واستمتع بتجربة تسوق توفر عليك الوقت والمال.',
  ),
  OnBoardingData(
    image: 'assets/images/on_boarding_3.png',
    titleDecription: '🔒 تسوق بثقة وأمان',
    subTitleDecription:
        'استمتع بوسائل دفع آمنة وتتبع مباشر لحالة طلباتك حتى وصولها إلى باب منزلك.',
  ),
  OnBoardingData(
    image: 'assets/images/on_boarding_4.png',
    titleDecription: '🚚 اطلب الآن واستلم بسرعة',
    subTitleDecription:
        'اختر منتجاتك المفضلة، أضفها إلى السلة، وأكمل طلبك في خطوات بسيطة مع خدمة توصيل موثوقة.',
  ),
];
