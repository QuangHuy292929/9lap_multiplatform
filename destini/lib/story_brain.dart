import 'story.dart';

class StoryBrain {
  int _storyNumber = 0;

  static const List<Story> _storyData = [
    Story(
      storyTitle:
          'Xe của bạn bị xẹp lốp trên một con đường vắng. Bạn quyết định đi nhờ xe. '
          'Một chiếc xe tải màu gỉ sét dừng lại bên cạnh bạn. Một người đàn ông với '
          'đôi mắt vô hồn mở cửa xe và hỏi: "Cần đi nhờ không?"',
      choice1: 'Đồng ý đi nhờ. Cảm ơn vì sự giúp đỡ!',
      choice2: 'Khoan đã, tốt hơn là tôi nên hỏi anh ta trước xem anh ta có phải là kẻ giết người không.',
      nextStory1: 2,
      nextStory2: 1,
    ),
    Story(
      storyTitle: 'Anh ta gật đầu chậm rãi, không hề bối rối trước câu hỏi.',
      choice1: 'Ít nhất anh ta thành thật. Tôi sẽ lên xe.',
      choice2: 'Chờ đã, tôi biết cách thay lốp.',
      nextStory1: 2,
      nextStory2: 3,
    ),
    Story(
      storyTitle:
          'Khi bạn bắt đầu lái xe, người lạ hỏi bạn có muốn nghe băng cassette '
          'yêu thích của anh ta không. Anh ta nhấn nút, và bạn nghe thấy tiếng la hét.',
      choice1: 'Tôi muốn xuống xe ngay!',
      choice2: 'Tôi thích bài này, hãy bật to lên!',
      nextStory1: 5,
      nextStory2: 4,
    ),
    Story(
      storyTitle:
          'Bạn thay lốp thành công, vẫy tay chào người lạ rồi tiếp tục hành trình '
          'an toàn. KẾT THÚC.',
      choice1: 'Bắt đầu lại',
      choice2: '',
    ),
    Story(
      storyTitle:
          'Bạn và người lạ hát cùng nhau suốt chặng đường và trở thành bạn tốt. '
          'KẾT THÚC.',
      choice1: 'Bắt đầu lại',
      choice2: '',
    ),
    Story(
      storyTitle:
          'Bạn nhảy khỏi xe khi nó đang chạy chậm và thoát nạn, nhưng phải đi bộ '
          'rất xa. KẾT THÚC.',
      choice1: 'Bắt đầu lại',
      choice2: '',
    ),
  ];

  String getStory() => _storyData[_storyNumber].storyTitle;
  String getChoice1() => _storyData[_storyNumber].choice1;
  String getChoice2() => _storyData[_storyNumber].choice2;

  void nextStory(int choiceNumber) {
    final current = _storyData[_storyNumber];
    if (buttonShouldBeVisible()) {
      _storyNumber = choiceNumber == 1 ? current.nextStory1 : current.nextStory2;
    } else {
      restart();
    }
  }

  void restart() => _storyNumber = 0;

  /// Nút lựa chọn 2 chỉ hiển thị khi chưa tới đoạn kết.
  bool buttonShouldBeVisible() => _storyData[_storyNumber].choice2.isNotEmpty;
}
