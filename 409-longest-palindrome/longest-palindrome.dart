class Solution {
  int longestPalindrome(String s) {
    int oddFlag = 0;
    int evenLength = 0;
    int currentCount = 0;

    if (s.length == 1) {
      return 1;
    }
    List<String> list = s.split('');
    while (list.isNotEmpty) {
      currentCount = list.where((char) => char == list.first).length;
      if (currentCount.isOdd) {
        if (oddFlag == 0) {
          oddFlag = 1;
        }
        evenLength = evenLength + currentCount - 1;
      }
      if (currentCount.isEven) {
        evenLength += currentCount;
      }
      list.removeWhere((char) => char == list.first);
    }
    return evenLength + oddFlag;
  }
}