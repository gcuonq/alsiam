# Chức năng Ôn từ vựng - Hướng dẫn sử dụng

## Tổng quan
Chức năng này cho phép người dùng ôn tập các từ vựng có trạng thái "Đã học" và "Đã nhớ" thông qua giao diện flashcard.

## Các file đã được tạo/chỉnh sửa

### 1. `WordChartScreen` (`lib/screens/vocabulary/word_chart_screen.dart`)
- **Chức năng mới**: 
  - Phương thức `fetchWordsForReview()`: Lấy danh sách từ có trạng thái "Đã học" và "Đã nhớ"
  - Phương thức `_navigateToReviewFlashcards()`: Xử lý khi nhấn nút "Ôn từ vựng"
  - Nút "Ôn từ vựng" chỉ được kích hoạt khi có từ cần ôn tập

### 2. `FlashcardPage` (`lib/screens/vocabulary/flashcard_page.dart`)
- **Tham số mới**:
  - `reviewWords`: Danh sách từ vựng cần ôn tập
  - `isReviewMode`: Xác định chế độ ôn tập
- **Chức năng mới**:
  - Chế độ ôn tập riêng biệt với UI đơn giản hơn
  - Chỉ hiển thị flashcard (không có listening/fill-in-blank)
  - Nút "Mình đã thuộc từ này" để đánh dấu từ là "Đã thuộc"

### 3. `CompletionPage` (`lib/screens/vocabulary/completion_page.dart`)
- **Tham số mới**: `isReviewMode` để hiển thị thông báo phù hợp
- Hiển thị thông báo hoàn thành ôn tập khác với học từ mới

## Cách sử dụng

### 1. Trong WordChartScreen:
```dart
// Khởi tạo WordChartScreen với token
WordChartScreen(token: userToken)
```

### 2. Khi nhấn nút "Ôn từ vựng":
- Hệ thống sẽ gọi API để lấy danh sách từ có trạng thái "Đã học" và "Đã nhớ"
- Nếu có từ cần ôn tập, chuyển đến FlashcardPage với chế độ ôn tập
- Nếu không có từ nào, hiển thị thông báo

### 3. Trong chế độ ôn tập:
- Người dùng xem từ vựng dưới dạng flashcard
- Có thể nhấn "Tiếp theo" để chuyển sang từ tiếp theo
- Có thể nhấn "Mình đã thuộc từ này" để đánh dấu từ là "Đã thuộc"
- Khi hoàn thành, chuyển đến trang CompletionPage

## API Endpoints sử dụng

### 1. Lấy danh sách từ vựng của user:
```
GET /word-user
Headers: Authorization: Bearer {token}
```

### 2. Cập nhật trạng thái từ vựng:
```
POST /word-user
Headers: Authorization: Bearer {token}
Body: {
  "wordID": int,
  "state": "Đã thuộc" | "Đã học" | "Đã nhớ"
}
```

## Lưu ý kỹ thuật

### 1. Cấu trúc dữ liệu từ API:
- Cần đảm bảo API trả về đúng cấu trúc với các trường cần thiết
- Có thể cần điều chỉnh phương thức `_convertReviewWordsToWordModel()` theo cấu trúc thực tế

### 2. Error Handling:
- Xử lý trường hợp không có token
- Xử lý lỗi khi gọi API
- Hiển thị loading state khi đang tải dữ liệu

### 3. Navigation:
- Sử dụng `Navigator.push()` để chuyển đến FlashcardPage
- Sử dụng `Navigator.pushReplacement()` khi hoàn thành

## Ví dụ sử dụng

```dart
// Trong widget cha
ElevatedButton(
  onPressed: () async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? '';
    
    if (token.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => WordChartScreen(token: token),
        ),
      );
    }
  },
  child: const Text('Xem thống kê từ vựng'),
)
```

## Tính năng có thể mở rộng

1. **Lọc từ theo độ khó**: Ôn tập từ theo mức độ khó
2. **Spaced Repetition**: Ôn tập theo thuật toán lặp lại ngắt quãng
3. **Thống kê ôn tập**: Theo dõi tiến độ ôn tập theo thời gian
4. **Nhắc nhở ôn tập**: Thông báo khi đến thời gian ôn tập