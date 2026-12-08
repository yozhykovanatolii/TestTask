import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html_parser;
import 'package:html/dom.dart';
import 'package:test_task_musconv/feature/home/data/models/playlist.dart';
import 'package:test_task_musconv/feature/home/data/models/song.dart';
import 'package:test_task_musconv/feature/home/exceptions/data_not_found_exception.dart';

class PlaylistClient {
  final http.Client _client = http.Client();

  static const int _maxConcurrentRequests = 5;

  static const Map<String, String> _headers = {
    'User-Agent':
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/131.0.0.0 Safari/537.36',
    'Accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8',
    'Accept-Language': 'ko-KR,ko;q=0.9,en-US;q=0.8',
    'Referer': 'https://www.genie.co.kr/',
  };

  Future<Playlist> parsePlaylistUrl(String url) async {
    try {
      final response = await _client.get(
        Uri.parse(url),
        headers: _headers,
      );

      if (response.statusCode != 200) {
        throw DataNotFoundException(
          'Failed to load playlist: HTTP ${response.statusCode}',
        );
      }

      final document = html_parser.parse(response.body);

      final songs = _parseSongs(document);

      if (songs.isEmpty) {
        throw DataNotFoundException('Playlist contains no songs');
      }

      final songsWithDuration = await _fetchSongDurations(
        songs,
        document,
      );

      return Playlist(
        name: _parsePlaylistName(document),
        avatar: _parsePlaylistAvatar(document),
        description: _parsePlaylistDescription(document),
        songs: songsWithDuration,
      );
    } catch (e) {
      rethrow;
    }
  }

  String _parsePlaylistName(Document document) {
    final value = document
        .querySelector('.playlist-info .info__title')
        ?.text
        .trim();

    return value != null && value.isNotEmpty ? value : 'Unknown playlist';
  }

  String? _parsePlaylistDescription(Document document) {
    final value = document
        .querySelector('.playlist-info .info__title--sub')
        ?.text
        .trim();

    return value != null && value.isNotEmpty ? value : null;
  }

  String? _parsePlaylistAvatar(Document document) {
    final covers = document.querySelector(
      '.playlist-info .covers',
    );

    if (covers == null) return null;

    final image = covers.querySelector('img');

    if (image != null) {
      final src = _firstNonEmpty([
        image.attributes['src'],
        image.attributes['data-src'],
        image.attributes['data-original'],
      ]);

      if (src != null) {
        return _normalizeImageUrl(src);
      }
    }

    final elements = [
      covers,
      ...covers.querySelectorAll('*'),
    ];

    for (final element in elements) {
      final style = element.attributes['style'];

      if (style == null) continue;

      final match = RegExp(
        r'''background-image\s*:\s*url\(["']?(.*?)["']?\)''',
      ).firstMatch(style);

      final url = match?.group(1);

      if (url != null && url.isNotEmpty) {
        return _normalizeImageUrl(url);
      }
    }

    return null;
  }

  String? _firstNonEmpty(List<String?> values) {
    for (final value in values) {
      if (value != null && value.isNotEmpty) {
        return value;
      }
    }

    return null;
  }

  String _normalizeImageUrl(String url) {
    if (url.startsWith('//')) {
      return 'https:$url';
    }

    if (url.startsWith('/')) {
      return 'https://www.genie.co.kr$url';
    }

    return url;
  }

  List<Song> _parseSongs(Document document) {
    final rows = document.querySelectorAll('tbody tr.list');

    final songs = <Song>[];

    for (final row in rows) {
      final info = row.querySelector('td.info');

      if (info == null) continue;

      final titleElement = info.querySelector('a.title');
      final titleAttribute = titleElement?.attributes['title']?.trim();

      final songName = titleAttribute != null && titleAttribute.isNotEmpty
          ? titleAttribute
          : titleElement?.text.trim() ?? '';

      final artist = info.querySelector('a.artist')?.text.trim() ?? '';
      final album = info.querySelector('a.albumtitle')?.text.trim() ?? '';

      songs.add(
        Song(
          name: songName,
          artist: artist,
          album: album,
        ),
      );
    }

    return songs;
  }

  Future<String> _getSongDuration(String songId) async {
    try {
      final uri = Uri.parse(
        'https://www.genie.co.kr/detail/songInfo?xgnm=$songId',
      );

      final response = await _client.get(
        uri,
        headers: _headers,
      );

      if (response.statusCode != 200) {
        throw DataNotFoundException(
          'Failed to load song duration: HTTP ${response.statusCode}',
        );
      }

      final document = html_parser.parse(response.body);

      final items = document.querySelectorAll(
        'div.info-zone ul.info-data li',
      );

      for (final item in items) {
        final label = item.querySelector('span.attr img')?.attributes['alt'];

        if (label == '재생시간') {
          final duration = item.querySelector('span.value')?.text.trim();

          if (duration != null && duration.isNotEmpty) {
            return duration;
          }
        }
      }

      throw DataNotFoundException(
        'Duration not found for song: $songId',
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Song>> _fetchSongDurations(
    List<Song> songs,
    Document document,
  ) async {
    final rows = document.querySelectorAll('tbody tr.list');

    final songIds = rows
        .map((row) => row.attributes['songid'])
        .where((id) => id != null && id.isNotEmpty)
        .cast<String>()
        .toList();

    if (songIds.length != songs.length) {
      throw DataNotFoundException(
        'Song IDs count does not match songs count',
      );
    }

    for (var i = 0; i < songs.length; i += _maxConcurrentRequests) {
      final end = (i + _maxConcurrentRequests).clamp(0, songs.length);

      final batchSongs = songs.sublist(i, end);
      final batchIds = songIds.sublist(i, end);

      final durations = await Future.wait(
        batchIds.map(_getSongDuration),
      );

      for (var j = 0; j < batchSongs.length; j++) {
        batchSongs[j].duration = durations[j];
      }
    }

    return songs;
  }
}
