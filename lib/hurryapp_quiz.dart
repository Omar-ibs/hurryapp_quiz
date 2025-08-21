void find_missing_ranges(List<int> frames) {
  int? startGap;
  List<List<int>> gaps = [];
  List<int>? longestGap;
  int counter = 0;

  for (int i = 0; i < frames.length - 1; i++) {
    for (int j = 0; j < frames.length - i - 1; j++) {
      if (frames[j] > frames[j + 1]) {
        int temp = frames[j];
        frames[j] = frames[j + 1];
        frames[j + 1] = temp;
      }
    }
  }

  int maxFrame = frames.last;

  for (int i = 1; i <= maxFrame; i++) {
    if (!frames.contains(i)) {
      counter++;
      startGap ??= i;
    } else {
      if (startGap != null) {
        int endGap = i - 1;
        gaps.add([startGap, endGap]);
        if (longestGap == null ||
            (endGap - startGap) > (longestGap[1] - longestGap[0])) {
          longestGap = [startGap, endGap];
        }
        startGap = null;
      }
    }
  }

  if (startGap != null) {
    int endGap = maxFrame;
    gaps.add([startGap, endGap]);
    if (longestGap == null ||
        (endGap - startGap) > (longestGap[1] - longestGap[0])) {
      longestGap = [startGap, endGap];
    }
  }

  print('"gaps":$gaps,\n"longest_gap":$longestGap,\n"missing_count":$counter');
}
