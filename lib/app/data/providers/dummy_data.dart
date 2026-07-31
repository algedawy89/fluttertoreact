class DummyData {
  static const List<Map<String, dynamic>> bannersJson = [
    {
      "id": "b1",
      "title": "عرض الجمعة المباركة من مطاعم القرموشي ",
      "subtitle": "خصم 20% على جميع أواني الجرة والتميس الملكي!",
      "type": "image",
      "mediaUrl": "assets/images/foods/offer.webp",
      "isClickable": true,
      "targetBranchId": "br_hasaba",
      "actionText": "استعرض الفئة والتفاصيل"
    },
    {
      "id": "b4",
      "title": "ترقبوا افتتاح فرع محافظة اب",
      "subtitle": "بعون الله سيتم فتح فرع محافظة اب قريبا",
      "type": "image",
      "mediaUrl": "assets/images/k6_cleand.webp",
      "isClickable": true,
      "targetBranchId": "br_ibb",
      "actionText": "استعرض الفئة والتفاصيل"
    },
    {
      "id": "b2",
      "title": "الفول اليمني الأصيل والجرة الفخارية",
      "subtitle": "طعم عريق يمتد لعقود بخلطة القرموشي السرية ✨",
      "type": "video",
      "mediaUrl": "assets/images/foods/foolegg2.webp",
      "isClickable": true,
      "targetBranchId": "br_hasaba",
      "actionText": "شاهد بالفيديو"
    },
    // {
    //   "id": "b3",
    //   "title": "خدمة التوصيل السريع متوفرة بكافة الفروع 🛵",
    //   "subtitle": "الحد الأدنى للطلب 500 ريال مع خيارات الدفع الإلكتروني متعددة",
    //   "type": "text",
    //   "mediaUrl": "",
    //   "isClickable": false,
    //   "targetBranchId": null,
    //   "actionText": null
    // }
  ];

  static const List<Map<String, dynamic>> categoriesJson = [
    {"id": "cat_all", "name": "الكل", "iconName": "restaurant_menu","iconPath":""},
    {"id": "cat_foul", "name": "قسم الفول", "iconName": "soup_kitchen","iconPath":"assets/images/icons/beans.webp"},
    {"id": "cat_tameez", "name": "قسم التميس", "iconName": "bakery_dining","iconPath":"assets/images/icons/bread.webp"},
    {"id": "cat_mahrooqat", "name": "قسم المحروقات", "iconName": "local_fire_department","iconPath":"assets/images/icons/lunch-box.webp"},
    {"id": "cat_liver", "name": "قسم الكبدة", "iconName": "set_meal","iconPath":"assets/images/icons/liver.webp"},
    {"id": "cat_beans", "name": "البقوليات", "iconName": "tapas","iconPath":"assets/images/icons/beans.webp"},
    {"id": "cat_eggs", "name": "قسم البيض", "iconName": "egg_alt","iconPath":"assets/images/icons/fried-egg.webp"},
    {"id": "cat_bread", "name": "قسم الخبز", "iconName": "breakfast_dining","iconPath":"assets/images/icons/breads.webp"},
    {"id": "cat_sandwiches", "name": "السندوتشات", "iconName": "fastfood", "iconPath":"assets/images/icons/fast-food.webp"},
    {"id": "cat_juices", "name": "العصائر", "iconName": "local_drink","iconPath":"assets/images/icons/drink.webp"},
    {"id": "cat_salads", "name": "السلطات والمقبلات", "iconName": "eco","iconPath":"assets/images/icons/salad.webp"},
    {"id": "cat_drinks", "name": "المشروبات", "iconName": "local_cafe","iconPath":"assets/images/icons/soda.webp"}
  ];

static const List<Map<String, dynamic>> wallets =  [
        {
          "id": "w1",
          "walletName": "ام فلوس (M-Floos)",
          "pointNumber": "339900",
          "logoUrl": "assets/images/m_floos.webp",
          "hexColor": "#733CBC"
        },
        {
          "id": "w2",
          "walletName": "كاش (Cash Wallet)",
          "pointNumber": "339900",
          "logoUrl": "assets/images/cash.webp",
          "hexColor": "#096765"
        },
        {
          "id": "w3",
          "walletName": "جيب (Jaib)",
          "pointNumber": "339900",
          "logoUrl": "assets/images/jaib.webp",
          "hexColor": "#C11A2E"
        },
        {
          "id": "w4",
          "walletName": "ون كاش (One Cash)",
          "pointNumber": "339900",
          "logoUrl": "assets/images/one_cash.webp",
          "hexColor": "#F1721D"
        }


      ];
  
  static  List<Map<String, dynamic>> branchesJson = [
    {
      "id": "br_hasaba",
      "name": "القرموشي - فرع الحصبة",
      "imageUrl": "assets/images/k4_cleand.webp",
      "address": "الحصبة جولة الساعة",
      "description": "الحد الادنى للطلب 500 ريال",
      "minOrder": 500.0,
      "isOpen": true,
      "governorate": "صنعاء",
      "morningHours": "الفترة الصباحية من الساعة 6 صباحاً حتى الساعة 11 ظهراً",
      "eveningHours": "الفترة المسائية من الساعة 4:30 عصراً حتى الساعة 11 مساء",
      "latitude": 15.378900,
      "longitude": 44.200100,
      "rating": 4.9,
      "phones": [
        {"number": "771234567", "isWhatsApp": true},
        {"number": "01234567", "isWhatsApp": false}
      ],
      "wallets": [wallets[0], wallets[1], wallets[2], wallets[3]],
    
      "reviews": [
        {
          "id": "r1",
          "userId": "u101",
          "userName": "ابراهيم الجداوي",
          "userAvatar": "assets/images/me.jpg",
          "rating": 5.0,
          "comment": "طعم الفول الجرة عريق جداً، الخبز التميس يصل ساخن ومقرمش دائماً!",
          "date": "2026-07-20",
          "branchId": "br_hasaba"
        },
        {
          "id": "r2",
          "userId": "u102",
          "userName": "فيصل العفيف",
          "userAvatar": "https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=150&auto=format&fit=crop&q=80",
          "rating": 4.8,
          "comment": "الخدمة ممتازة والدفع عبر جوال باي سريع وسهل بدون تأخير.",
          "date": "2026-07-22",
          "branchId": "br_hasaba"
        }
      ]
    },
    {
      "id": "br_hadda",
      "name": " القرموشي - فرع حدة",
      "imageUrl": "assets/images/k1_cleand.webp",
      "address": "شارع حدة - مقابل مركز كميران",
      "description": "الحد الادنى للطلب 700 ريال",
      "minOrder": 700.0,
      "isOpen": false, // CLOSED BRANCH TO TEST RESTRICTIONS
      "governorate": "صنعاء",
      "morningHours": "الفترة الصباحية من الساعة 6:30 صباحاً حتى 11:30 ظهراً",
      "eveningHours": "الفترة المسائية من الساعة 5:00 عصراً حتى 11:30 مساء",
      "latitude": 15.335500,
      "longitude": 44.195000,
      "rating": 4.7,
      "phones": [
        {"number": "777889900", "isWhatsApp": true},
        {"number": "01445566", "isWhatsApp": false}
      ],
      "wallets": [wallets[0], wallets[2], wallets[3]],
      
      "reviews": [
        {
          "id": "r3",
          "userId": "u103",
          "userName": "سارة الشامي",
          "userAvatar": "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&auto=format&fit=crop&q=80",
          "rating": 4.5,
          "comment": "فرع راقي ونظيف جداً.",
          "date": "2026-07-15",
          "branchId": "br_hadda"
        }
      ]
    },
    {
      "id": "br_ibb",
      "name": "القرموشي فرع اب",
      "imageUrl": "assets/images/k7_cleand.webp",
      "address": "الدائري - جوار فندق  اب جاردن",
      "description": "الحد الادنى للطلب 500 ريال",
      "minOrder": 500.0,
      "isOpen": true,
      "governorate": "اب",
      "morningHours": "الفترة الصباحية من الساعة 6 صباحاً حتى الساعة 11 ظهراً",
      "eveningHours": "الفترة المسائية من الساعة 4:30 عصراً حتى الساعة 11 مساء",
      "latitude": 13.97373301332202,
      "longitude": 44.16493204685147,
      "rating": 4.9,
      "phones": [
        {"number": "733445566", "isWhatsApp": true}
      ],
      "wallets": [ wallets[1], wallets[2], wallets[3]],
      
      "reviews": []
    }
  ];

  static const List<Map<String, dynamic>> mealsJson = [
    // --- Hasaba Branch Meals ---
    {
      "id": "m1",
      "name": "فول جرة سادة بالزبدة البلدي",
      "imageUrl": "assets/images/foods/fool3.webp",
      "price": 600.0,
      "category": "قسم الفول",
      "branchId": "br_hasaba",
      "hasOffer": true,
      "offerPrice": 500.0,
      "discountPercentage": 17,
      "isVisible": true,
      "description": "فول جرة فخاري مطبوخ على النار الهادئة مع كمون وسمن بلدي طازج"
    },
    {
      "id": "m2",
      "name": "فول القرموشي المخصوص بالبيض والجبن",
      "imageUrl": "assets/images/foods/foolegg2.webp",
      "price": 900.0,
      "category": "قسم الفول",
      "branchId": "br_hasaba",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "فول مدمس مع البيض المقلي والجبن السائل والخلطة اليمنية الحارة"
    },
    {
      "id": "m3",
      "name": "تميس سادة مقرمش",
      "imageUrl": "assets/images/foods/tameez.webp",
      "price": 150.0,
      "category": "قسم التميس",
      "branchId": "br_hasaba",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "خبز تميس يمني محضر بالفرن الحراري التقليدي"
    },
    {
      "id": "m4",
      "name": "تميس بالجبن والموزاريلات",
      "imageUrl": "assets/images/foods/tameez2.webp",
      "price": 450.0,
      "category": "قسم التميس",
      "branchId": "br_hasaba",
      "hasOffer": true,
      "offerPrice": 380.0,
      "discountPercentage": 15,
      "isVisible": true,
      "description": "خبز تميس محشي بخلطة أجبان الموزاريلا والشيدر الملكية"
    },
    {
      "id": "m5",
      "name": "مقللقل لحم بلد المحروق (صاج فخار)",
      "imageUrl": "assets/images/foods/mklkl.webp",
      "price": 2200.0,
      "category": "قسم المحروقات",
      "branchId": "br_hasaba",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "قطع لحم غنم طازجة مطبوخة على الصاج الفخاري المشتعل مع الفلفل والروماني"
    },
    {
      "id": "m6",
      "name": "سندوتش فول بالبيض والجبن الشيدر",
      "imageUrl": "assets/images/foods/foolegg.webp",
      "price": 350.0,
      "category": "السندوتشات",
      "branchId": "br_hasaba",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "سندوتش خبز صمولي محشي بخلطة الفول والبيض والجبن"
    },
    {
      "id": "m7",
      "name": "عصير مانجو طازج بالزبيب ",
      "imageUrl": "assets/images/foods/mangozbeb.webp",
      "price": 600.0,
      "category": "العصائر",
      "branchId": "br_hasaba",
      "hasOffer": true,
      "offerPrice": 500.0,
      "discountPercentage": 16,
      "isVisible": true,
      "description": "عصير مانجو يمني طبيعي 100% بارد ومنعش"
    },
    {
      "id": "m8",
      "name": "سلطة خضراء مع المقبلات والحمر",
      "imageUrl": "assets/images/foods/salad.webp",
      "price": 300.0,
      "category": "السلطات والمقبلات",
      "branchId": "br_hasaba",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "خضار طازجة مشكلة مع صوص الحمر الخفيف والليمون"
    },
    {
      "id": "m9",
      "name": "شاي عدني بالحليب والهيل",
      "imageUrl": "assets/images/foods/shayadny.webp",
      "price": 200.0,
      "category": "المشروبات",
      "branchId": "br_hasaba",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "شاي أحمر مغلي بالحليب الممتاز ونكهة الهيل والقرنفل"
    },

    // --- Hadda Branch Meals ---
    {
      "id": "m10",
      "name": "فول طاوة مخصوص",
      "imageUrl": "assets/images/foods/foolmakhsos.webp",
      "price": 700.0,
      "category": "قسم الفول",
      "branchId": "br_hadda",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "فول مطبوخ على الطاوة النارية مع زيت الزيتون الصافي"
    },
    // --- Liver (كبدة) ---
    {
      "id": "m11",
      "name": "كبدة غنمي بلدي طازجة",
      "imageUrl": "assets/images/foods/kebda.webp",
      "price": 1500.0,
      "category": "قسم الكبدة",
      "branchId": "br_hasaba",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "كبدة غنمي طازجة محضرة مع البصل والطماطم والفلفل الحار"
    },
    {
      "id": "m12",
      "name": "كبدة بالجبن",
      "imageUrl": "assets/images/foods/kebda_cheese.webp",
      "price": 1800.0,
      "category": "قسم الكبدة",
      "branchId": "br_hadda",
      "hasOffer": true,
      "offerPrice": 1600.0,
      "discountPercentage": 11,
      "isVisible": true,
      "description": "كبدة طرية ممزوجة بجبنة الشيدر السائحة"
    },
    // --- Legumes (بقوليات) ---
    {
      "id": "m13",
      "name": "فاصوليا ناشفة",
      "imageUrl": "assets/images/foods/fasolianashifa.webp",
      "price": 700.0,
      "category": "البقوليات",
      "branchId": "br_hasaba",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "فاصوليا مطبوخة على الطريقة اليمنية بدون مرق"
    },
    {
      "id": "m14",
      "name": "عدس بالطماطم",
      "imageUrl": "assets/images/foods/ads.webp",
      "price": 600.0,
      "category": "البقوليات",
      "branchId": "br_hadda",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "عدس أصفر مطبوخ بالبهارات وقطع الطماطم الطازجة"
    },
    // --- Bread (خبز) ---
    {
      "id": "m15",
      "name": "خبز ملوح يمني كبير",
      "imageUrl": "assets/images/foods/moloah.webp",
      "price": 300.0,
      "category": "قسم الخبز",
      "branchId": "br_hasaba",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "خبز ملوح ضخم ومقرمش مخبوز في التنور"
    },
    {
      "id": "m16",
      "name": "خبز رطب",
      "imageUrl": "assets/images/foods/tameez2.webp",
      "price": 100.0,
      "category": "قسم الخبز",
      "branchId": "br_ibb",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "خبز طري وحار من التنور مباشرة"
    },
    // --- Juices (عصائر) ---
    {
      "id": "m17",
      "name": "عصير ليمون بالنعناع",
      "imageUrl": "assets/images/foods/lemon.webp",
      "price": 400.0,
      "category": "العصائر",
      "branchId": "br_hasaba",
      "hasOffer": true,
      "offerPrice": 300.0,
      "discountPercentage": 25,
      "isVisible": true,
      "description": "عصير ليمون طازج ومثلج مع أوراق النعناع"
    },
    {
      "id": "m18",
      "name": "عصير مانجو طبيعي",
      "imageUrl": "assets/images/foods/mango.webp",
      "price": 500.0,
      "category": "العصائر",
      "branchId": "br_hadda",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "عصير مانجو يمني ثقيل وطازج"
    },
    // --- Eggs (بيض) ---
    {
      "id": "m19",
      "name": "شكشوكة عدنية",
      "imageUrl": "assets/images/foods/shakshoka.webp",
      "price": 800.0,
      "category": "قسم البيض",
      "branchId": "br_hasaba",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "بيض مقلي مع الخضار والبهارات العدنية الأصيلة"
    },
    {
      "id": "m20",
      "name": "بيض عيون صاج",
      "imageUrl": "assets/images/foods/eggsag.webp",
      "price": 600.0,
      "category": "قسم البيض",
      "branchId": "br_ibb",
      "hasOffer": false,
      "offerPrice": 0.0,
      "discountPercentage": 0,
      "isVisible": true,
      "description": "بيض عيون محضر على الصاج الساخن مع رشة كمون"
    }
  ];

  static const Map<String, dynamic> sampleUserJson = {
    "id": "usr_99",
    "username": "ابراهيم الجداوي",
    "phone": "775544332",
    "avatarUrl": "assets/images/me.jpg",
    "address": "صنعاء - الحصبة - جوار جولة الساعة",
    "linkedBranchId": "br_hasaba"
  };
}
