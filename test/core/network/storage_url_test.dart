import 'package:flutter_test/flutter_test.dart';
import 'package:rendezvous_community/src/core/network/storage_url.dart';

void main() {
  const lan = 'http://192.168.0.235:8000/storage/v1/object/public/avatars/u1/p%20a.jpg';

  test('moves a stored storage URL to the server the app is using', () {
    expect(
      rebaseStorageUrl(lan, 'https://social235.tail1fcaa0.ts.net'),
      'https://social235.tail1fcaa0.ts.net/storage/v1/object/public/avatars/u1/p%20a.jpg',
    );
  });

  test('moves it back when the app returns to the LAN address', () {
    const tunnel = 'https://social235.tail1fcaa0.ts.net/storage/v1/object/public/avatars/u1/a.jpg';
    expect(
      rebaseStorageUrl(tunnel, 'http://192.168.0.235:8000/'),
      'http://192.168.0.235:8000/storage/v1/object/public/avatars/u1/a.jpg',
    );
  });

  test('keeps a path prefix of the configured server and the query string', () {
    expect(
      rebaseStorageUrl(
        'https://old.example.com/api/storage/v1/render/image/public/posts/x.jpg?width=200',
        'https://new.example.com/social',
      ),
      'https://new.example.com/social/storage/v1/render/image/public/posts/x.jpg?width=200',
    );
  });

  test('covers signed URLs and the media gateway', () {
    expect(
      rebaseStorageUrl('http://10.0.0.5/storage/v1/object/sign/attachments/a.jpg?token=t', 'https://n.example.com'),
      'https://n.example.com/storage/v1/object/sign/attachments/a.jpg?token=t',
    );
    expect(
      rebaseStorageUrl('http://10.0.0.5:8000/media/v1/object/videos/v.mp4', 'https://n.example.com:8443'),
      'https://n.example.com:8443/media/v1/object/videos/v.mp4',
    );
  });

  test('leaves other URLs and unusable bases alone', () {
    const external = 'https://images.example.org/storage/photo.jpg';
    expect(rebaseStorageUrl(external, 'https://n.example.com'), external);
    expect(rebaseStorageUrl(lan, null), lan);
    expect(rebaseStorageUrl(lan, ''), lan);
    expect(rebaseStorageUrl(lan, 'not a url'), lan);
    expect(rebaseStorageUrl('data:image/png;base64,AAAA', 'https://n.example.com'), 'data:image/png;base64,AAAA');
    expect(
      rebaseStorageUrl('ftp://h/storage/v1/object/public/a.jpg', 'https://n.example.com'),
      'ftp://h/storage/v1/object/public/a.jpg',
    );
  });

  test('returns the same string when nothing changes', () {
    const same = 'https://n.example.com/storage/v1/object/public/avatars/a.jpg';
    expect(identical(rebaseStorageUrl(same, 'https://n.example.com'), same), isTrue);
  });
}
