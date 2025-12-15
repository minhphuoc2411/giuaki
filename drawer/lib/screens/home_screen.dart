import 'package:flutter/material.dart';
import '../models/lesson_model.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/lesson_header.dart';
import '../widgets/image_container.dart';
import '../widgets/thumbnail_list.dart';
import '../utils/animations.dart';

// Import các màn hình bài con
import 'embedded_lessons/news_page.dart';          // Bài 1
import 'embedded_lessons/welcome_page.dart';       // Bài 3.1
import 'embedded_lessons/hotel_list_page.dart';    // Bài 3.2
import 'embedded_lessons/auth_forms.dart';         // Bài 5 - THÊM IMPORT
import 'embedded_lessons/color_changer.dart';      // Bài 4
import 'embedded_lessons/counter_app.dart';        // Bài 4
import 'embedded_lessons/countdown_timer.dart';    // Bài 4
import 'embedded_lessons/course_list.dart';        // Bài 2
import 'embedded_lessons/product_list.dart';       // Bài 6
import 'embedded_lessons/store_product_list.dart'; // Bài 7
import 'embedded_lessons/login_form.dart';         // Bài 8

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  int selectedIndex = 0;
  int selectedImageIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final List<Lesson> lessons = [
    Lesson(
      title: "Bài tập 1:",
      color: Colors.blue.shade50,
      iconColor: Colors.blue.shade700,
      icon: Icons.article_rounded,
      images: ["assets/images/bt1.jpg"],
    ),
    Lesson(
      title: "Bài tập 2:",
      color: Colors.green.shade50,
      iconColor: Colors.green.shade700,
      icon: Icons.school_rounded,
      images: ["assets/images/bt2.jpg"],
    ),
    Lesson(
      title: "Bài tập 3:",
      color: Colors.orange.shade50,
      iconColor: Colors.orange.shade700,
      icon: Icons.travel_explore_rounded,
      images: ["assets/images/bt3_1.jpg", "assets/images/bt3_2.jpg"],
    ),
    Lesson(
      title: "Bài tập 4:",
      color: Colors.purple.shade50,
      iconColor: Colors.purple.shade700,
      icon: Icons.storage_rounded,
      images: ["assets/images/bt4_1.png"],
    ),
    Lesson(
      title: "Bài tập 5:",
      color: Colors.teal.shade50,
      iconColor: Colors.teal.shade700,
      icon: Icons.login_rounded, // Icon phù hợp với auth
      images: ["assets/images/bt5_1.jpg", "assets/images/bt5_2.jpg"],
    ),
    Lesson(
      title: "Bài tập 6:",
      color: Colors.indigo.shade50,
      iconColor: Colors.indigo.shade700,
      icon: Icons.bug_report_rounded,
      images: ["assets/images/bt6.png"],
    ),
    Lesson(
      title: "Bài tập 7:",
      color: Colors.red.shade50,
      iconColor: Colors.red.shade700,
      icon: Icons.shopping_cart_rounded,
      images: ["assets/images/bt7_1.png", "assets/images/bt7_2.png"],
    ),
    Lesson(
      title: "Bài tập 8:",
      color: Colors.cyan.shade50,
      iconColor: Colors.cyan.shade700,
      icon: Icons.login_rounded,
      images: ["assets/images/bt8_1.png", "assets/images/bt8_2.png"],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _scaleAnimation = createScaleAnimation(_animationController);
    _fadeAnimation = createFadeAnimation(_animationController);
    _slideAnimation = createSlideAnimation(_animationController);

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _changeLesson(int index) {
    setState(() {
      selectedIndex = index;
      selectedImageIndex = 0;
      _animationController.reset();
      _animationController.forward();
    });
    Navigator.of(context).pop();
  }

  void _nextImage() {
    if (selectedImageIndex < lessons[selectedIndex].images.length - 1) {
      setState(() {
        selectedImageIndex++;
        _animationController.reset();
        _animationController.forward();
      });
    }
  }

  void _previousImage() {
    if (selectedImageIndex > 0) {
      setState(() {
        selectedImageIndex--;
        _animationController.reset();
        _animationController.forward();
      });
    }
  }

  void _openLessonApp(BuildContext context, int appIndex) {
    Widget screen;
    
    switch (appIndex) {
      case 0:
        screen = ColorChangerScreen();
        break;
      case 1:
        screen = CounterScreen();
        break;
      case 2:
        screen = CountdownScreen();
        break;
      default:
        screen = Container(child: Text("App không tồn tại"));
    }
    
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentLesson = lessons[selectedIndex];
    final images = currentLesson.images;
    final hasMultipleImages = images.length > 1;

    // Xử lý các bài tập đặc biệt
    switch (selectedIndex) {
      case 0: // Bài 1: News Page
        return Scaffold(
          drawer: CustomDrawer(
            lessons: lessons,
            selectedIndex: selectedIndex,
            onLessonSelected: _changeLesson,
          ),
          appBar: CustomAppBar(),
          body: NewsPage(),
        );
      
      case 1: // Bài 2: Course List
        return Scaffold(
          drawer: CustomDrawer(
            lessons: lessons,
            selectedIndex: selectedIndex,
            onLessonSelected: _changeLesson,
          ),
          appBar: CustomAppBar(),
          body: CourseListScreen(),
        );
      
      case 2: // Bài 3: Travel App
        return _buildLesson3Screen(context);
      
      case 3: // Bài 4: Ứng dụng Flutter
        return _buildLesson4Screen(context);
      
      case 4: // Bài 5: Auth Forms
        return Scaffold(
          drawer: CustomDrawer(
            lessons: lessons,
            selectedIndex: selectedIndex,
            onLessonSelected: _changeLesson,
          ),
          appBar: CustomAppBar(),
          body: AuthFormsScreen(),
        );
      
      case 5: // Bài 6: API Product List
        return Scaffold(
          drawer: CustomDrawer(
            lessons: lessons,
            selectedIndex: selectedIndex,
            onLessonSelected: _changeLesson,
          ),
          appBar: CustomAppBar(),
          body: ProductListScreen(),
        );
      
      case 6: // Bài 7: Store Product List
        return Scaffold(
          drawer: CustomDrawer(
            lessons: lessons,
            selectedIndex: selectedIndex,
            onLessonSelected: _changeLesson,
          ),
          appBar: CustomAppBar(),
          body: StoreProductListScreen(),
        );
      
      case 7: // Bài 8: Login Form
        return Scaffold(
          drawer: CustomDrawer(
            lessons: lessons,
            selectedIndex: selectedIndex,
            onLessonSelected: _changeLesson,
          ),
          appBar: CustomAppBar(),
          body: LoginForm(),
        );
      
      default:
        return _buildNormalScreen(context, currentLesson, hasMultipleImages, images);
    }
  }

  // MÀN HÌNH CHO BÀI 3 - TRAVEL APP
  Widget _buildLesson3Screen(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(
        lessons: lessons,
        selectedIndex: selectedIndex,
        onLessonSelected: _changeLesson,
      ),
      appBar: CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.orange.shade700.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.travel_explore_rounded,
                      color: Colors.orange.shade700,
                      size: 28,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Bài tập 3: Travel App",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Chọn ứng dụng để chạy:",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 30),
            
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildAppButton3(
                    context,
                    0,
                    Icons.person,
                    Colors.orange,
                    "Welcome Page",
                    "Trang chào mừng với search và grid ảnh",
                  ),
                  SizedBox(height: 20),
                  _buildAppButton3(
                    context,
                    1,
                    Icons.hotel,
                    Colors.deepOrange,
                    "Hotel List",
                    "Danh sách khách sạn với filter",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget nút ứng dụng (cho bài 3)
  Widget _buildAppButton3(BuildContext context, int appIndex, 
      IconData icon, Color color, String title, String description) {
    return InkWell(
      onTap: () {
        Widget screen;
        if (appIndex == 0) {
          screen = WelcomePage();
        } else {
          screen = HotelListPage();
        }
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.withOpacity(0.3)),
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: color,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  // MÀN HÌNH CHO BÀI 4
  Widget _buildLesson4Screen(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(
        lessons: lessons,
        selectedIndex: selectedIndex,
        onLessonSelected: _changeLesson,
      ),
      appBar: CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.purple.shade700.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.storage_rounded,
                      color: Colors.purple.shade700,
                      size: 28,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Bài tập 4: Ứng dụng Flutter",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Chọn ứng dụng để chạy:",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 30),
            
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildAppButton(
                    context,
                    0,
                    Icons.color_lens,
                    Colors.purple,
                    "Color Changer",
                    "Đổi màu nền ngẫu nhiên",
                  ),
                  SizedBox(height: 20),
                  _buildAppButton(
                    context,
                    1,
                    Icons.add_circle,
                    Colors.blue,
                    "Counter App",
                    "Đếm số tăng/giảm",
                  ),
                  SizedBox(height: 20),
                  _buildAppButton(
                    context,
                    2,
                    Icons.timer,
                    Colors.orange,
                    "Countdown Timer",
                    "Hẹn giờ đếm ngược",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget nút ứng dụng (cho bài 4)
  Widget _buildAppButton(BuildContext context, int appIndex, 
      IconData icon, Color color, String title, String description) {
    return InkWell(
      onTap: () => _openLessonApp(context, appIndex),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.withOpacity(0.3)),
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: color,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  // Màn hình bình thường - hiển thị ảnh (không còn bài nào dùng nữa)
  Widget _buildNormalScreen(BuildContext context, Lesson currentLesson,
      bool hasMultipleImages, List<String> images) {
    return Scaffold(
      drawer: CustomDrawer(
        lessons: lessons,
        selectedIndex: selectedIndex,
        onLessonSelected: _changeLesson,
      ),
      appBar: CustomAppBar(),
      body: ScaleTransition(
        scale: _scaleAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LessonHeader(
                    lesson: currentLesson,
                    selectedImageIndex: selectedImageIndex,
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: ImageContainer(
                      lesson: currentLesson,
                      selectedImageIndex: selectedImageIndex,
                      hasMultipleImages: hasMultipleImages,
                      onPrevious: _previousImage,
                      onNext: _nextImage,
                      onImageSelected: (index) {
                        setState(() {
                          selectedImageIndex = index;
                          _animationController.reset();
                          _animationController.forward();
                        });
                      },
                    ),
                  ),
                  if (hasMultipleImages && images.length > 1) ...[
                    const SizedBox(height: 16),
                    ThumbnailList(
                      lesson: currentLesson,
                      images: images,
                      selectedImageIndex: selectedImageIndex,
                      onImageSelected: (index) {
                        setState(() {
                          selectedImageIndex = index;
                          _animationController.reset();
                          _animationController.forward();
                        });
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}