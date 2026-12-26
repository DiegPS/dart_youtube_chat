import 'package:dart_youtube_chat/src/parser.dart';
import 'package:test/test.dart';

void main() {
  test('reads the video id when the canonical link is undefined', () {
    const html = '<link rel="canonical" href="undefined">'
        '"INNERTUBE_API_KEY":"key","clientVersion":"2.20261224.01.00",'
        '"likeEndpoint":{"status":"LIKE","target":{"videoId":"UCvY_rNl1N8"}},'
        '"continuation":"abc"';
    final options = getOptionsFromLivePage(html);
    expect(options.liveId, 'UCvY_rNl1N8');
    expect(options.continuation, 'abc');
  });
}
