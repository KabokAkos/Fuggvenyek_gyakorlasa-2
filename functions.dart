void main() {
  //reverseInteger
  int reverseInteger(int number) {
    String numStr = number.toString();
    String reversed = "";
    for (int i = numStr.length - 1; i >= 0; i--) {
      reversed = reversed + numStr[i];
    }
    return int.parse(reversed);
  }

  //sortNumbersDes
  int sortNumbersDes(int number) {
    String numStr = number.toString();
    List<String> list = numStr.split('');
    list.sort();
    List<String> reversedList = list.reversed.toList();
    String resultStr = reversedList.join();
    return int.parse(resultStr);
  }

  //duplicates
  List<dynamic> duplicates(List<dynamic> arr) {
    List<dynamic> seen = [];
    List<dynamic> result = [];
    for (var item in arr) {
      if (seen.contains(item)) {
        result.add(item);
      } else {
        seen.add(item);
      }
    }
    return result;
  }

  //grade
  String grade(int total, int points) {
    double percent = (points / total) * 100;
    if (percent >= 90) {
      return "A";
    } else if (percent >= 75) {
      return "B";
    } else if (percent >= 60) {
      return "C";
    } else if (percent >= 45) {
      return "D";
    } else {
      return "F";
    }
  }

  //gausSum
  int gausSum(int integer) {
    int sum = 0;
    for (int i = 0; i <= integer; i++) {
      sum = sum + i;
    }
    return sum;
  }

  print("725 --> ${reverseInteger(725)}");
  print("1094 --> ${sortNumbersDes(1094)}");
  print("Eredmény: ${duplicates([0, 1, 2, 3, 4, 5])}");
  print("Total: 100, Points: 95 --> ${grade(100, 95)}");
  print("100 --> ${gausSum(100)}");
}
