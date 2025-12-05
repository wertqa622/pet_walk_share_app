import 'package:flutter/material.dart';

void main() {
  runApp(const PetDiaryApp());
}

// 앱의 시작점입니다.
class PetDiaryApp extends StatelessWidget {
  const PetDiaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '반려동물 산책 다이어리',
      debugShowCheckedModeBanner: false, // 오른쪽 상단 'Debug' 띠 제거
      theme: ThemeData(
        // 앱 전반적인 색상 테마 설정
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        // 기본 폰트 스타일 지정
        fontFamily: 'Pretendard', // (선택사항) 예쁜 한글 폰트가 있다면 적용하세요.
      ),
      home: const HomeScreen(), // 홈 화면으로 이동
    );
  }
}

// 상태(State)를 가지는 홈 화면 위젯입니다. (하단 탭 전환을 위해 필요)
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 현재 선택된 하단 네비게이션 바의 인덱스 (기본값: 0 - 홈)
  int _selectedIndex = 0;

  // 하단 탭을 눌렀을 때 실행되는 함수
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      // 실제 앱에서는 여기서 index에 따라 다른 화면을 보여주는 로직이 들어갑니다.
      // 예: body: _widgetOptions.elementAt(_selectedIndex)
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. 상단 앱바 (커스텀 디자인)
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120.0), // 앱바 높이 설정
        child: Container(
          decoration: const BoxDecoration(
            // 보라색 그라데이션 배경 적용
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA)],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // 왼쪽 정렬
                mainAxisAlignment: MainAxisAlignment.center, // 수직 중앙 정렬
                children: const [
                  // 메인 타이틀 아이콘과 텍스트
                  Row(
                    children: [
                      Icon(Icons.pets, color: Colors.white70),
                      SizedBox(width: 8),
                      Text(
                        '반려동물 산책 다이어리',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  // 환영 문구
                  Text(
                    '산책러버님 환영합니다',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      // 2. 본문 영역
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // 상단 타이틀과 추가 버튼 영역
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // 양 끝으로 배치
              children: [
                const Text(
                  '나의 반려동물',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                // 파란색 추가 버튼
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: 반려동물 추가 화면으로 이동하는 기능 구현
                    print('추가 버튼 클릭됨');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, // 버튼 배경색
                    foregroundColor: Colors.white, // 글자 및 아이콘 색
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20), // 둥근 모서리
                    ),
                  ),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('추가'),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 등록된 반려동물 없음 안내 카드
            Container(
              width: double.infinity, // 너비를 꽉 채움
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white, // 배경색
                borderRadius: BorderRadius.circular(12), // 둥근 모서리
                border: Border.all(color: Colors.grey.shade300), // 회색 테두리
                boxShadow: [
                  // 살짝 그림자 효과
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: const [
                  Text(
                    '등록된 반려동물이 없습니다.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "위 '추가' 버튼을 눌러 반려동물을 등록해주세요.",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // 3. 하단 네비게이션 바
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // 탭이 4개 이상일 때 고정형으로 설정
        currentIndex: _selectedIndex, // 현재 선택된 탭 인덱스
        onTap: _onItemTapped, // 탭 클릭 시 실행될 함수 연결
        selectedItemColor: Colors.blue, // 선택된 아이템 색상
        unselectedItemColor: Colors.grey, // 선택되지 않은 아이템 색상
        showUnselectedLabels: true, // 선택되지 않은 라벨도 표시
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home), // 선택되었을 때 아이콘
            label: '홈',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: '산책',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: '피드',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: '프로필',
          ),
        ],
      ),
    );
  }
}