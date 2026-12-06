// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'community_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class CommunityLocalizationsId extends CommunityLocalizations {
  CommunityLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get disclaimer => 'Konten ini opini pengguna, bukan rekomendasi investasi.';

  @override
  String get retry => 'Coba lagi';

  @override
  String get cancel => 'Batal';

  @override
  String get delete => 'Hapus';

  @override
  String get save => 'Simpan';

  @override
  String get close => 'Tutup';

  @override
  String get you => 'Anda';

  @override
  String get edited => '(diedit)';

  @override
  String get justNow => 'baru saja';

  @override
  String minutesAgo(int count) {
    return '$count mnt';
  }

  @override
  String hoursAgo(int count) {
    return '$count j';
  }

  @override
  String daysAgo(int count) {
    return '$count h';
  }

  @override
  String get errorNetwork => 'Tidak ada koneksi. Periksa jaringan Anda.';

  @override
  String errorUnauthenticated(String host) {
    return 'Sesi berakhir. Silakan login ulang di $host.';
  }

  @override
  String get errorRateLimited => 'Terlalu cepat. Coba lagi sebentar lagi.';

  @override
  String get errorContentBlocked => 'Konten mengandung kata atau frasa yang tidak diizinkan.';

  @override
  String get errorInvalidInput => 'Data tidak valid.';

  @override
  String get errorForbidden => 'Anda tidak memiliki akses untuk aksi ini.';

  @override
  String get errorNotFound => 'Konten tidak ditemukan atau sudah dihapus.';

  @override
  String get errorUnavailable => 'Layanan sedang tidak tersedia. Coba lagi nanti.';

  @override
  String get errorUnknown => 'Terjadi kesalahan. Coba lagi.';

  @override
  String get feedLatest => 'Terbaru';

  @override
  String get feedFollowing => 'Mengikuti';

  @override
  String get feedEmpty => 'Belum ada post. Jadilah yang pertama!';

  @override
  String get feedFollowingEmpty => 'Belum ada post dari user yang Anda ikuti.';

  @override
  String stockFeedEmpty(String code) {
    return 'Belum ada diskusi tentang \$$code.';
  }

  @override
  String get userFeedEmpty => 'Belum ada post.';

  @override
  String newPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count post baru', one: '1 post baru');
    return '$_temp0';
  }

  @override
  String get composePrompt => 'Apa pendapat Anda tentang pasar hari ini?';

  @override
  String get composeTitle => 'Buat post';

  @override
  String get composeHint =>
      'Tulis analisis Anda. Gunakan \$KODE untuk menandai saham atau indeks dan @username untuk menyebut user.';

  @override
  String get composeSubmit => 'Kirim';

  @override
  String composeCharsLeft(int count) {
    return '$count karakter tersisa';
  }

  @override
  String get composeAddImage => 'Tambah gambar';

  @override
  String get composeAddImageOrPdf => 'Lampirkan gambar atau PDF';

  @override
  String get documentTooLarge => 'PDF maksimal 10 MB.';

  @override
  String get documentOpenFailed => 'Dokumen tidak bisa dibuka. Coba lagi.';

  @override
  String get documentFallbackName => 'Dokumen.pdf';

  @override
  String openDocument(String name) {
    return 'Buka $name';
  }

  @override
  String get errorAttachmentNotAllowed =>
      'Format lampiran ini tidak diterima di chat ini. Chat CS menerima format sesuai daftar dari server; chat lain hanya gambar.';

  @override
  String get composeRemoveImage => 'Hapus gambar';

  @override
  String get composeTooManyImages => 'Maksimal 4 gambar';

  @override
  String get composeImageTooLarge => 'Ukuran gambar maksimal 5 MB';

  @override
  String get composePosted => 'Post terkirim';

  @override
  String get sentimentLabel => 'Sentimen';

  @override
  String get sentimentBullish => 'Bullish';

  @override
  String get sentimentBearish => 'Bearish';

  @override
  String get sentimentNeutral => 'Netral';

  @override
  String get sentimentNone => 'Tanpa';

  @override
  String get like => 'Suka';

  @override
  String get unlike => 'Batal suka';

  @override
  String get comment => 'Komentar';

  @override
  String get reply => 'Balas';

  @override
  String get postDetail => 'Post';

  @override
  String get postNotFound => 'Post tidak ditemukan atau sudah dihapus.';

  @override
  String get postDeleted => 'Post dihapus';

  @override
  String get deletePostConfirm => 'Hapus post ini?';

  @override
  String get deleteCommentConfirm => 'Hapus komentar ini?';

  @override
  String get comments => 'Komentar';

  @override
  String get noComments => 'Belum ada komentar. Mulai diskusi!';

  @override
  String get writeComment => 'Tulis komentar…';

  @override
  String replyingTo(String name) {
    return 'Membalas $name';
  }

  @override
  String get commentDeleted => '[komentar dihapus]';

  @override
  String viewMoreReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lihat $count balasan lainnya',
      one: 'Lihat 1 balasan lainnya',
    );
    return '$_temp0';
  }

  @override
  String get loadMoreComments => 'Muat komentar lainnya';

  @override
  String get continueThread => 'Lanjutkan thread';

  @override
  String get commentSortTop => 'Disarankan';

  @override
  String get commentSortLatest => 'Terbaru';

  @override
  String get commentSortTooltip => 'Urutkan komentar';

  @override
  String get commentsFirst => 'Jadilah yang pertama berkomentar';

  @override
  String viewMoreComments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lihat $count komentar lainnya',
      one: 'Lihat 1 komentar lainnya',
    );
    return '$_temp0';
  }

  @override
  String get addComment => 'Tambahkan komentar…';

  @override
  String get threadContext => 'Melanjutkan thread';

  @override
  String get collapse => 'Ciutkan';

  @override
  String get expand => 'Bentangkan';

  @override
  String hiddenReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count balasan disembunyikan',
      one: '1 balasan disembunyikan',
    );
    return '$_temp0';
  }

  @override
  String get newCommentsAvailable => 'Ada komentar baru';

  @override
  String get report => 'Laporkan';

  @override
  String get reportTitle => 'Laporkan konten';

  @override
  String get reportDetailsHint => 'Keterangan tambahan (opsional)';

  @override
  String get reportSent => 'Laporan terkirim. Terima kasih.';

  @override
  String get reasonSpam => 'Spam';

  @override
  String get reasonAbuse => 'Pelecehan / kasar';

  @override
  String get reasonScam => 'Penipuan';

  @override
  String get reasonPumpAndDump => 'Ajakan goreng saham';

  @override
  String get reasonMisinformation => 'Informasi menyesatkan';

  @override
  String get reasonOther => 'Lainnya';

  @override
  String get block => 'Blokir';

  @override
  String get unblock => 'Buka blokir';

  @override
  String blockConfirm(String name) {
    return 'Blokir $name? Anda tidak akan saling melihat post, komentar, dan pesan.';
  }

  @override
  String blocked(String name) {
    return '$name diblokir';
  }

  @override
  String unblockConfirm(String name) {
    return 'Buka blokir $name? Anda akan kembali bisa saling melihat post, komentar, dan pesan.';
  }

  @override
  String unblocked(String name) {
    return '$name tidak lagi diblokir';
  }

  @override
  String get blockedUsersTitle => 'Akun yang diblokir';

  @override
  String get blockedUsersHint => 'Lihat dan buka blokir akun yang Anda blokir.';

  @override
  String get blockedUsersEmpty => 'Belum ada akun yang Anda blokir.';

  @override
  String get blockedUsersManage => 'Kelola';

  @override
  String get follow => 'Ikuti';

  @override
  String get followingLabel => 'Mengikuti';

  @override
  String followers(int count) {
    return '$count pengikut';
  }

  @override
  String followingCount(int count) {
    return '$count mengikuti';
  }

  @override
  String postsCount(int count) {
    return '$count post';
  }

  @override
  String get profileStatPosts => 'Post';

  @override
  String get profileStatFollowers => 'Pengikut';

  @override
  String get followsYou => 'Mengikuti Anda';

  @override
  String get sendMessage => 'Kirim pesan';

  @override
  String get editProfile => 'Ubah profil';

  @override
  String get displayName => 'Nama tampilan';

  @override
  String get bio => 'Bio';

  @override
  String get changeAvatar => 'Ganti foto';

  @override
  String get profileNotFound => 'User tidak ditemukan.';

  @override
  String get watch => 'Pantau';

  @override
  String get watching => 'Dipantau';

  @override
  String watchers(int count) {
    return '$count pemantau';
  }

  @override
  String get stockDiscussion => 'Diskusi';

  @override
  String get stockNotFound => 'Kode saham atau indeks tidak valid.';

  @override
  String get chats => 'Chat';

  @override
  String get noChats => 'Belum ada percakapan.';

  @override
  String get selectChat => 'Pilih percakapan untuk mulai chat.';

  @override
  String get newGroup => 'Grup baru';

  @override
  String get groupName => 'Nama grup';

  @override
  String get addMembers => 'Tambah anggota';

  @override
  String get create => 'Buat';

  @override
  String get searchUsers => 'Cari user…';

  @override
  String members(int count) {
    return '$count anggota';
  }

  @override
  String get online => 'Online';

  @override
  String typing(String name) {
    return '$name sedang mengetik…';
  }

  @override
  String get typingMany => 'Beberapa orang sedang mengetik…';

  @override
  String get typingSomeone => 'Seseorang sedang mengetik…';

  @override
  String get messageHint => 'Tulis pesan…';

  @override
  String get messageDeleted => '[pesan dihapus]';

  @override
  String get messageFailed => 'Gagal terkirim. Ketuk untuk kirim ulang.';

  @override
  String get messageRead => 'Dibaca';

  @override
  String get messageSent => 'Terkirim';

  @override
  String get messageSending => 'Mengirim…';

  @override
  String get messagePending => 'Menunggu dikirim';

  @override
  String get offlineBanner => 'Anda sedang offline. Menampilkan data tersimpan.';

  @override
  String get offlineChatBanner => 'Anda sedang offline. Pesan teks dikirim otomatis saat tersambung kembali.';

  @override
  String get errorAttachmentOffline => 'Gambar dan dokumen hanya bisa dikirim saat online.';

  @override
  String get reconnecting => 'Menyambungkan ulang…';

  @override
  String get attachment => '[lampiran]';

  @override
  String get replyToMessage => 'Balas pesan';

  @override
  String get deleteMessageConfirm => 'Hapus pesan ini untuk semua orang?';

  @override
  String get leaveRoom => 'Keluar';

  @override
  String get mute => 'Bisukan';

  @override
  String get unmute => 'Aktifkan suara';

  @override
  String get sendShortcutHint => 'Enter untuk kirim, Shift+Enter untuk baris baru';

  @override
  String get notifications => 'Notifikasi';

  @override
  String get noNotifications => 'Belum ada notifikasi.';

  @override
  String get markAllRead => 'Tandai semua dibaca';

  @override
  String notifReply(String name) {
    return '$name membalas Anda';
  }

  @override
  String notifMention(String name) {
    return '$name menyebut Anda';
  }

  @override
  String notifLike(String name, int count, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name dan $others lainnya menyukai konten Anda',
      one: '$name menyukai konten Anda',
    );
    return '$_temp0';
  }

  @override
  String notifFollow(String name) {
    return '$name mulai mengikuti Anda';
  }

  @override
  String notifMessage(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pesan baru dari $name',
      one: 'Pesan baru dari $name',
    );
    return '$_temp0';
  }

  @override
  String get someone => 'Seseorang';

  @override
  String get typingShort => 'mengetik…';

  @override
  String get messageDelivered => 'Diterima';

  @override
  String get pollAddTooltip => 'Tambah polling';

  @override
  String get pollRemove => 'Hapus polling';

  @override
  String pollOptionHint(int index) {
    return 'Pilihan $index';
  }

  @override
  String get pollAddOption => 'Tambah pilihan';

  @override
  String get pollDuration => 'Durasi';

  @override
  String get pollDuration1h => '1 jam';

  @override
  String get pollDuration6h => '6 jam';

  @override
  String get pollDuration1d => '1 hari';

  @override
  String get pollDuration3d => '3 hari';

  @override
  String get pollDuration7d => '7 hari';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count suara', zero: 'Belum ada suara');
    return '$_temp0';
  }

  @override
  String pollEndsIn(String time) {
    return 'Sisa $time';
  }

  @override
  String get pollEnded => 'Polling selesai';

  @override
  String get pollYourVote => 'Pilihan Anda';

  @override
  String get pollInvalidDraft => 'Isi 2–4 pilihan berbeda, masing-masing maksimal 40 karakter.';

  @override
  String pollTimeMinutes(int count) {
    return '$count menit';
  }

  @override
  String pollTimeHours(int count) {
    return '$count jam';
  }

  @override
  String pollTimeDays(int count) {
    return '$count hari';
  }

  @override
  String get errorPollClosed => 'Polling sudah berakhir.';

  @override
  String get errorAlreadyVoted => 'Anda sudah memilih di polling ini.';

  @override
  String get errorOwnPoll => 'Anda tidak bisa memilih di polling sendiri.';

  @override
  String get errorInvalidPoll => 'Polling tidak valid. Periksa pilihan dan durasinya.';

  @override
  String get errorDuplicateContent => 'Konten yang sama sudah dikirim berulang kali. Coba lagi beberapa menit lagi.';

  @override
  String get errorUserMuted => 'Akun Anda sedang dibatasi dan belum bisa mengirim konten.';

  @override
  String get today => 'Hari ini';

  @override
  String get yesterday => 'Kemarin';

  @override
  String get supportOfficialBadge => 'CS Resmi';

  @override
  String get supportOfficialChannel => 'Layanan resmi';

  @override
  String get supportOpenLink => 'Buka panduan';

  @override
  String get supportRatePrompt => 'Beri nilai layanan ini';

  @override
  String get supportRated => 'Terima kasih atas penilaian Anda';

  @override
  String get errorSecretRequestBlocked =>
      'Pesan ditahan: CS tidak boleh meminta OTP, PIN, atau password. Supervisor sudah diberi tahu.';

  @override
  String get supportTitle => 'Bantuan / Chat CS';

  @override
  String get supportPickTopic => 'Apa yang bisa kami bantu?';

  @override
  String get supportPickTopicHint => 'Pilih topik agar CS yang tepat langsung membantu Anda.';

  @override
  String get supportHistory => 'Lihat riwayat chat';

  @override
  String supportOutOfHours(String time) {
    return 'CS sedang di luar jam layanan. Pesan Anda dibalas mulai $time.';
  }

  @override
  String get supportStatusWaiting => 'Menunggu CS';

  @override
  String supportQueueAhead(int count) {
    return '$count tiket di depan Anda';
  }

  @override
  String supportStatusHandled(String name) {
    return 'Ditangani oleh $name – CS Resmi';
  }

  @override
  String get supportStatusWaitingYou => 'Menunggu balasan Anda';

  @override
  String get supportStatusResolved => 'Selesai';

  @override
  String get supportStatusClosed => 'Ditutup';

  @override
  String get supportMenu => 'Menu bantuan';

  @override
  String get supportEndChat => 'Akhiri chat';

  @override
  String get supportEndConfirm => 'Akhiri chat dan tandai tiket ini selesai?';

  @override
  String get supportComplaint => 'Ajukan pengaduan';

  @override
  String get supportComplaintConfirm =>
      'Tiket ini akan dicatat sebagai pengaduan resmi dengan tenggat penyelesaian. Lanjutkan?';

  @override
  String get supportReportFake => 'Laporkan CS palsu';

  @override
  String get supportReportFakeHint => 'Ceritakan kejadiannya: siapa yang menghubungi, lewat apa, dan apa yang diminta.';

  @override
  String get supportSend => 'Kirim';

  @override
  String get supportMyTickets => 'Tiket saya';

  @override
  String get supportNoTickets => 'Belum ada tiket.';

  @override
  String get supportNewTicket => 'Buat tiket baru';

  @override
  String get supportRateTitle => 'Nilai layanan CS';

  @override
  String get supportRateComment => 'Komentar (opsional)';

  @override
  String get supportRateSubmit => 'Kirim nilai';

  @override
  String supportSensitiveWarning(String kinds, String host) {
    return 'Pesan ini berisi $kinds dan akan disamarkan. CS $host tidak pernah meminta OTP, PIN, atau password.';
  }

  @override
  String get supportKindOtp => 'kode OTP';

  @override
  String get supportKindPassword => 'password/PIN';

  @override
  String get supportKindCard => 'nomor kartu';

  @override
  String get supportKindNik => 'NIK';

  @override
  String get supportKindAccount => 'nomor rekening';

  @override
  String get supportComplaintFiled => 'Pengaduan dicatat. Tenggat penyelesaian tampil di chat.';

  @override
  String get supportFakeReported => 'Laporan terkirim. Tim kami segera menindaklanjuti.';

  @override
  String get supportClosed => 'Chat diakhiri.';

  @override
  String get officialAccountBadge => 'Resmi';

  @override
  String get pinnedLabel => 'Disematkan';

  @override
  String get announcementLabel => 'Pengumuman';

  @override
  String notifAnnouncement(String name) {
    return '$name membuat pengumuman';
  }

  @override
  String supportTicketClosedNotice(String ticket) {
    return 'Tiket #$ticket sudah ditutup dan tidak bisa dibalas lagi.';
  }

  @override
  String supportTicketMeta(String date, String status) {
    return '$date · $status';
  }

  @override
  String supportRating(int rating) {
    return 'Nilai $rating/5';
  }

  @override
  String get supportUnavailable => 'Chat CS belum tersedia. Coba lagi sebentar lagi.';

  @override
  String get errorUnsupportedType =>
      'Jenis file tidak didukung. Gambar: JPEG, PNG, WebP, atau GIF (foto profil tanpa GIF). Chat CS juga menerima dokumen dan video sesuai daftar format dari server.';

  @override
  String get errorFileTooLarge =>
      'File terlalu besar. Batasnya 5 MB untuk gambar dan 2 MB untuk foto profil; batas dokumen dan video di chat CS diatur server.';

  @override
  String get errorEmptyFile => 'File kosong. Pilih file lain.';

  @override
  String get errorInvalidImage => 'Gambar rusak atau tidak bisa dibaca. Coba gambar lain.';

  @override
  String get errorImageTooLarge => 'Resolusi gambar terlalu besar. Maksimal 10.000 piksel per sisi dan 40 megapiksel.';

  @override
  String get errorInvalidPdf => 'PDF rusak atau tidak bisa dibaca.';

  @override
  String get errorPdfEncrypted =>
      'PDF yang dikunci kata sandi tidak bisa dikirim. Buka kuncinya dulu, lalu kirim ulang.';

  @override
  String get errorPdfActiveContent =>
      'PDF berisi skrip, file tersemat, atau konten aktif lain. Simpan ulang sebagai PDF biasa (misalnya lewat Cetak ke PDF), lalu kirim ulang.';

  @override
  String get errorUploadForbidden => 'Anda tidak diizinkan mengunggah file ke sini.';

  @override
  String get errorTooManyUploads => 'Batas unggahan hari ini sudah tercapai. Coba lagi besok.';

  @override
  String get errorUploadBusy => 'Server unggahan sedang sibuk. Coba lagi sebentar lagi.';

  @override
  String get errorStorageUnavailable => 'Unggahan file sedang tidak tersedia. Coba lagi nanti.';

  @override
  String get errorConsentRequired => 'Setujui Syarat & Ketentuan dan Pedoman Komunitas terbaru untuk mengirim konten.';

  @override
  String get consentDeclined => 'Belum terkirim. Setujui dokumen terbaru untuk mengirim; tulisan Anda tetap tersimpan.';

  @override
  String get consentTitle => 'Persetujuan diperlukan';

  @override
  String get consentIntro => 'Sebelum ikut berdiskusi, baca dan setujui dokumen berikut.';

  @override
  String consentAgree(String documents) {
    return 'Saya telah membaca dan menyetujui $documents.';
  }

  @override
  String get consentAccept => 'Setuju';

  @override
  String get consentLater => 'Nanti';

  @override
  String get consentRead => 'Baca';

  @override
  String get consentReview => 'Tinjau';

  @override
  String get consentAccepted => 'Terima kasih. Persetujuan Anda sudah tersimpan.';

  @override
  String consentBannerUpdated(String documents) {
    return '$documents diperbarui — tinjau dan setujui.';
  }

  @override
  String consentBannerRequired(String documents) {
    return 'Tinjau dan setujui $documents untuk ikut berdiskusi.';
  }

  @override
  String legalVersion(int version, String date) {
    return 'Versi $version · berlaku $date';
  }

  @override
  String get legalChanges => 'Yang berubah';

  @override
  String get listAnd => 'dan';

  @override
  String get accountSettingsTitle => 'Privasi & akun';

  @override
  String get accountLegalSection => 'Dokumen hukum';

  @override
  String get accountDataSection => 'Data Anda';

  @override
  String get accountExport => 'Unduh data saya';

  @override
  String get accountExportHint => 'Salinan data komunitas Anda dalam format JSON. Bisa diunduh 3 kali sehari.';

  @override
  String get accountExportSaved => 'Data komunitas Anda sudah diunduh.';

  @override
  String get accountExportLimit => 'Unduh data dibatasi 3 kali sehari. Coba lagi besok.';

  @override
  String get accountExportPending =>
      'Data Anda sedang disiapkan. Kami akan mengirim notifikasi saat siap, lalu ketuk Unduh data saya lagi.';

  @override
  String get accountDelete => 'Hapus akun komunitas';

  @override
  String get accountDeleteHint => 'Menghapus profil dan konten komunitas Anda. Akun trading tidak terpengaruh.';

  @override
  String get accountDeleteTitle => 'Hapus akun komunitas?';

  @override
  String get accountDeleteIntro => 'Yang terjadi bila akun komunitas dihapus:';

  @override
  String get accountDeleteContent => 'Postingan, komentar, dan pesan chat Anda dihapus dari tampilan semua orang.';

  @override
  String get accountDeleteArchive => 'Salinan konten tetap diarsipkan untuk regulator sesuai ketentuan hukum.';

  @override
  String get accountDeleteRelations => 'Pengikut, akun yang Anda ikuti, blokir, dan bisukan dihapus.';

  @override
  String get accountDeleteSupport =>
      'Tiket layanan CS tetap tercatat untuk keperluan kepatuhan, tetapi pesan dan lampiran chat CS ikut dihapus.';

  @override
  String accountDeleteTrading(String host) {
    return 'Akun trading $host Anda tidak terpengaruh.';
  }

  @override
  String get accountDeleteFresh => 'Saat membuka komunitas lagi, profil komunitas baru yang kosong akan dibuat.';

  @override
  String accountDeleteRejoin(String time) {
    return 'Setelah dihapus, Anda baru bisa membuka komunitas lagi setelah $time.';
  }

  @override
  String get errorUserBanned => 'Akun Anda diblokir dari fitur komunitas.';

  @override
  String errorRejoinCooldownIn(String time) {
    return 'Akun komunitas Anda baru saja dihapus. Anda bisa bergabung lagi dalam $time.';
  }

  @override
  String get errorRejoinCooldown => 'Akun komunitas Anda baru saja dihapus. Silakan coba lagi nanti.';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'Ketik $word untuk konfirmasi';
  }

  @override
  String get accountDeleteWord => 'HAPUS';

  @override
  String get accountDeleteConfirm => 'Hapus akun';

  @override
  String get accountDeleteProgress => 'Menghapus akun komunitas…';

  @override
  String get accountDeleted => 'Akun komunitas Anda sudah dihapus.';

  @override
  String get deletedAccount => 'Akun terhapus';

  @override
  String get deletedAccountSubtitle => 'Akun ini sudah dihapus';

  @override
  String get deletedAccountNotice => 'Pengguna ini sudah menghapus akunnya. Riwayat chat tetap bisa dibaca.';

  @override
  String get errorNewAccountImage => 'Akun baru belum bisa melampirkan gambar. Coba lagi beberapa hari lagi.';

  @override
  String get errorNewAccountLink => 'Akun baru belum bisa membagikan tautan. Coba lagi beberapa hari lagi.';

  @override
  String get errorLinkBlocked => 'Tautan ini tidak diizinkan.';

  @override
  String get errorContactBlocked => 'Konten ini tidak bisa dikirim karena melanggar Pedoman Komunitas.';

  @override
  String errorSlowMode(int seconds) {
    return 'Slow mode aktif. Tunggu $seconds detik sebelum mengirim lagi.';
  }

  @override
  String get errorSlowModeShort => 'Slow mode aktif. Tunggu sebentar sebelum mengirim lagi.';

  @override
  String get errorDmNotAllowed => 'Pengguna ini tidak menerima pesan langsung dari Anda.';

  @override
  String get errorDmRequestLimit =>
      'Tunggu sampai penerima menerima permintaan pesan Anda sebelum mengirim pesan lagi.';

  @override
  String get errorOfficialNoDm => 'Akun resmi tidak menerima pesan langsung. Hubungi CS untuk bantuan.';

  @override
  String get officialDmNotice => 'Akun resmi tidak menerima pesan. Hubungi CS untuk bantuan.';

  @override
  String get officialContact => 'Hubungi CS';

  @override
  String get errorSocialDisabled => 'Fitur komunitas sementara tidak tersedia. Chat CS tetap bisa dipakai.';

  @override
  String get errorEditWindowExpired => 'Batas waktu edit sudah lewat.';

  @override
  String get errorPollNotEditable => 'Post dengan polling tidak bisa diedit.';

  @override
  String get errorImageBlocked => 'Gambar ini tidak bisa diunggah karena melanggar Pedoman Komunitas.';

  @override
  String get errorImageCheckUnavailable => 'Pemeriksaan gambar sedang tidak tersedia. Coba lagi sebentar lagi.';

  @override
  String get errorAppealExists => 'Banding untuk ini sudah pernah diajukan.';

  @override
  String get errorAppealWindowClosed => 'Batas waktu pengajuan banding sudah lewat.';

  @override
  String get errorAppealNotAllowed => 'Keputusan ini tidak bisa diajukan banding.';

  @override
  String get errorAppealReason => 'Alasan banding 10–1000 karakter.';

  @override
  String get errorQueryTooShort => 'Kata kunci terlalu pendek.';

  @override
  String get errorQueryTooLong => 'Kata kunci terlalu panjang.';

  @override
  String get errorShareNotAllowed => 'Post tidak bisa dibagikan ke chat ini.';

  @override
  String get errorTooManyTargets => 'Terlalu banyak tujuan untuk sekali kirim.';

  @override
  String get errorDuplicateTarget => 'Tujuan ini sudah ada di daftar kirim.';

  @override
  String get errorBlockedTarget => 'Tidak bisa mengirim ke akun ini.';

  @override
  String get errorNotMember => 'Anda bukan anggota chat ini.';

  @override
  String get errorUserNotFound => 'Pengguna tidak ditemukan.';

  @override
  String get errorInvalidTarget => 'Tujuan kirim tidak valid.';

  @override
  String get shareReasonDmNotAllowed => 'Tidak menerima pesan';

  @override
  String get shareReasonCannotSend => 'Tidak bisa dikirimi';

  @override
  String get shareReasonAdminsOnly => 'Hanya admin yang bisa mengirim';

  @override
  String get shareReasonRoomDisabled => 'Room sedang ditutup';

  @override
  String get shareReasonMessageRequest => 'Dikirim sebagai permintaan pesan';

  @override
  String get errorRequestNotFound => 'Permintaan pesan sudah tidak ada.';

  @override
  String get errorInvalidQuietHours => 'Jam tenang tidak valid.';

  @override
  String get socialUnavailableTitle => 'Komunitas sedang tidak tersedia';

  @override
  String get socialUnavailableBody => 'Fitur komunitas sedang dalam pemeliharaan. Chat CS tetap bisa dipakai.';

  @override
  String get featureUnavailable => 'Fitur ini sedang tidak tersedia.';

  @override
  String get updateRequiredTitle => 'Perbarui aplikasi';

  @override
  String get updateRequiredBody =>
      'Versi aplikasi ini tidak lagi didukung fitur komunitas. Perbarui aplikasi untuk melanjutkan.';

  @override
  String get moderationHeld => 'Menunggu tinjauan';

  @override
  String get moderationHeldHint => 'Hanya Anda yang bisa melihatnya sampai ditinjau moderator.';

  @override
  String get moderationHidden => 'Disembunyikan moderator';

  @override
  String get moderationHiddenHint => 'Konten ini tidak terlihat oleh orang lain.';

  @override
  String get messageRequests => 'Permintaan pesan';

  @override
  String get messageRequestsEmpty => 'Tidak ada permintaan pesan.';

  @override
  String messageRequestMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count pesan', one: '1 pesan');
    return '$_temp0';
  }

  @override
  String messageRequestIntro(String name) {
    return '$name belum Anda ikuti. Terima untuk membalas, atau tolak untuk menyembunyikan permintaan ini.';
  }

  @override
  String get messageRequestAccept => 'Terima';

  @override
  String get messageRequestDecline => 'Tolak';

  @override
  String get messageRequestBlock => 'Blokir & laporkan';

  @override
  String messageRequestBlockConfirm(String name) {
    return 'Blokir $name dan laporkan permintaan ini sebagai spam?';
  }

  @override
  String get messageRequestAccepted => 'Permintaan diterima.';

  @override
  String get messageRequestDeclined => 'Permintaan ditolak.';

  @override
  String get messageRequestImageHidden => 'Gambar diburamkan sampai Anda menerima permintaan.';

  @override
  String dmRequestSenderNotice(String name, int max) {
    return 'Bila $name belum mengikuti Anda, pesan Anda masuk sebagai permintaan pesan. Anda bisa mengirim hingga $max pesan sampai permintaan diterima.';
  }

  @override
  String dmRequestLimitNotice(String name, int max) {
    return 'Anda sudah mengirim $max pesan. Tunggu $name menerima permintaan pesan Anda.';
  }

  @override
  String get accountMessagesSection => 'Pesan langsung';

  @override
  String get dmPolicyTitle => 'Siapa yang bisa mengirim pesan langsung';

  @override
  String get dmPolicyEveryone => 'Semua orang';

  @override
  String get dmPolicyEveryoneHint => 'Orang yang tidak Anda ikuti masuk ke Permintaan pesan.';

  @override
  String get dmPolicyFollowing => 'Hanya yang saya ikuti';

  @override
  String get dmPolicyNone => 'Tidak ada';

  @override
  String get dmPolicyNoneHint => 'Percakapan yang sudah ada tetap berjalan.';

  @override
  String get dmPolicySaved => 'Pengaturan pesan disimpan.';

  @override
  String get mentionPolicySection => 'Mention';

  @override
  String get mentionPolicyTitle => 'Siapa yang bisa menyebut saya';

  @override
  String get mentionPolicyHint =>
      'Orang lain tetap bisa menulis @nama Anda, tetapi bila tidak diizinkan Anda tidak diberi tahu dan nama Anda tidak muncul di saran.';

  @override
  String get mentionPolicyEveryone => 'Semua orang';

  @override
  String get mentionPolicyFollowing => 'Hanya yang saya ikuti';

  @override
  String get mentionPolicyNone => 'Tidak ada';

  @override
  String get mentionPolicySaved => 'Pengaturan mention disimpan.';

  @override
  String get appealAction => 'Ajukan banding';

  @override
  String get appealTitle => 'Ajukan banding';

  @override
  String get appealHint => 'Jelaskan mengapa menurut Anda keputusan ini keliru (10–1000 karakter).';

  @override
  String get appealSubmit => 'Kirim banding';

  @override
  String get appealSent => 'Banding terkirim. Kami akan memberi tahu hasilnya.';

  @override
  String get myAppeals => 'Banding saya';

  @override
  String get myAppealsEmpty => 'Belum ada banding.';

  @override
  String get appealStatusPending => 'Sedang ditinjau';

  @override
  String get appealStatusAccepted => 'Diterima';

  @override
  String get appealStatusRejected => 'Ditolak';

  @override
  String get appealTargetSanction => 'Sanksi akun';

  @override
  String get appealTargetPost => 'Post';

  @override
  String get appealTargetComment => 'Komentar';

  @override
  String get appealTargetMessage => 'Pesan';

  @override
  String appealDecisionNote(String note) {
    return 'Catatan: $note';
  }

  @override
  String get activeSanctions => 'Sanksi aktif';

  @override
  String get noActiveSanctions => 'Tidak ada sanksi aktif.';

  @override
  String get sanctionWarning => 'Peringatan';

  @override
  String get sanctionMute => 'Dibatasi mengirim konten';

  @override
  String get sanctionBan => 'Akun diblokir';

  @override
  String sanctionUntil(String date) {
    return 'Sampai $date';
  }

  @override
  String get sanctionPermanent => 'Tanpa batas waktu';

  @override
  String get accountAppealsSection => 'Banding & sanksi';

  @override
  String get accountAppealsHint => 'Lihat sanksi aktif dan status banding Anda.';

  @override
  String get notifAppealAccepted => 'Banding Anda diterima';

  @override
  String get notifAppealRejected => 'Banding Anda ditolak';

  @override
  String get notificationSettings => 'Notifikasi';

  @override
  String get notificationSettingsHint => 'Atur notifikasi di aplikasi dan push per jenis, serta jam tenang.';

  @override
  String get notifTypeReply => 'Balasan';

  @override
  String get notifTypeMention => 'Mention';

  @override
  String get notifTypeLike => 'Suka';

  @override
  String get notifTypeFollow => 'Pengikut baru';

  @override
  String get notifTypeMessage => 'Pesan chat';

  @override
  String get notifTypeAnnouncement => 'Pengumuman';

  @override
  String get notifTypeAppeal => 'Banding';

  @override
  String get notifTypeTrade => 'Transaksi';

  @override
  String get notifTypeTradeHint => 'Order dan transaksi saham';

  @override
  String get notifTypeFunds => 'Dana';

  @override
  String get notifTypeFundsHint => 'Setoran, penarikan, dan RDN';

  @override
  String get notifTypeMarket => 'Pasar';

  @override
  String get notifTypeMarketHint => 'Alert harga, IPO, dan aksi korporasi';

  @override
  String get notifTypeHostInfo => 'Info';

  @override
  String notifTypeHostInfoHint(String host) {
    return 'Informasi lain dari $host';
  }

  @override
  String get notifTypePromo => 'Promo';

  @override
  String get notifTypePromoHint => 'Promo dan penawaran';

  @override
  String notifSectionHost(String host) {
    return 'Notifikasi $host';
  }

  @override
  String get notifGroupNew => 'Baru';

  @override
  String get notifGroupEarlier => 'Sebelumnya';

  @override
  String notifHostImportantHint(String host) {
    return 'Pesan penting dari $host selalu dikirim, termasuk saat jam tenang.';
  }

  @override
  String get notifInApp => 'Di aplikasi';

  @override
  String get notifPush => 'Push';

  @override
  String get notifSupportAlwaysOn => 'Pesan dari CS resmi selalu dikirim.';

  @override
  String get quietHours => 'Jam tenang';

  @override
  String get quietHoursHint => 'Push ditunda selama jam tenang (WIB). Notifikasi di aplikasi tetap masuk.';

  @override
  String get quietHoursStart => 'Mulai';

  @override
  String get quietHoursEnd => 'Selesai';

  @override
  String quietHoursRange(String start, String end) {
    return '$start–$end WIB';
  }

  @override
  String notifFollowMany(String name, int others) {
    return '$name dan $others lainnya mulai mengikuti Anda';
  }

  @override
  String get searchTitle => 'Cari';

  @override
  String get searchHint => 'Cari post, pengguna, \$KODE, #hashtag';

  @override
  String get searchTabAll => 'Semua';

  @override
  String get searchTabPosts => 'Post';

  @override
  String get searchTabUsers => 'Pengguna';

  @override
  String get searchTabStocks => 'Saham & Indeks';

  @override
  String get searchTabHashtags => 'Hashtag';

  @override
  String searchMinLength(int min) {
    return 'Ketik minimal $min karakter.';
  }

  @override
  String searchNoResults(String query) {
    return 'Tidak ada hasil untuk \"$query\".';
  }

  @override
  String get searchSeeAll => 'Lihat semua';

  @override
  String postsLast7Days(int count) {
    return '$count post (7 hari)';
  }

  @override
  String get trendingHashtags => 'Hashtag trending';

  @override
  String hashtagFeedEmpty(String tag) {
    return 'Belum ada post dengan #$tag.';
  }

  @override
  String get trendingTitle => 'Trending';

  @override
  String get trendingStocks => 'Saham & Indeks';

  @override
  String get trendingRising => 'Naik daun';

  @override
  String get trendingPosts => 'Populer';

  @override
  String get trendingWindowDay => '24 jam';

  @override
  String get trendingWindowWeek => '7 hari';

  @override
  String get trendingEmpty => 'Belum ada data trending.';

  @override
  String trendingPostCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count post', one: '1 post');
    return '$_temp0';
  }

  @override
  String trendingGrowth(String percent) {
    return '+$percent%';
  }

  @override
  String get sentimentTitle => 'Sentimen komunitas';

  @override
  String get sentimentNoData => 'Belum ada post berlabel sentimen.';

  @override
  String sentimentBasedOn(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'Dari $count post', one: 'Dari 1 post');
    return '$_temp0';
  }

  @override
  String get editAction => 'Edit';

  @override
  String get editPostTitle => 'Edit post';

  @override
  String get editCommentTitle => 'Edit komentar';

  @override
  String get editSaved => 'Perubahan disimpan.';

  @override
  String get bookmarkAdd => 'Simpan';

  @override
  String get bookmarkRemove => 'Hapus dari simpanan';

  @override
  String get bookmarksTitle => 'Disimpan';

  @override
  String get bookmarksEmpty => 'Belum ada post yang disimpan.';

  @override
  String get bookmarkAdded => 'Post disimpan.';

  @override
  String get bookmarkRemoved => 'Dihapus dari simpanan.';

  @override
  String get reactionAdd => 'Beri reaksi';

  @override
  String get shareToChat => 'Kirim ke chat';

  @override
  String get sharePickRoom => 'Kirim ke…';

  @override
  String get shareMessageHint => 'Tambahkan pesan (opsional)';

  @override
  String get shareSent => 'Post dikirim ke chat.';

  @override
  String get shareNoRooms => 'Belum ada chat. Mulai percakapan dulu.';

  @override
  String get postLinkCopy => 'Salin tautan';

  @override
  String get postLinkShare => 'Bagikan ke aplikasi lain';

  @override
  String get postLinkCopied => 'Tautan disalin.';

  @override
  String get postLinkUnavailable => 'Postingan dari tautan ini tidak tersedia.';

  @override
  String get profileLinkCopy => 'Salin tautan profil';

  @override
  String get profileLinkShare => 'Bagikan profil';

  @override
  String get profileLinkUnavailable => 'Profil dari tautan ini tidak tersedia.';

  @override
  String get ideaAdd => 'Ide';

  @override
  String get ideaEditorTitle => 'Jejak ide';

  @override
  String get ideaStockLabel => 'Kode saham';

  @override
  String get ideaStockHint => 'Cari kode saham, mis. BBCA';

  @override
  String get ideaMentionedLabel => 'Dari tulisan';

  @override
  String ideaStockMismatch(String codes, String code) {
    return 'Tulisan menyebut $codes, bukan \$$code. Pilih saham yang sama atau sebutkan \$$code di tulisan.';
  }

  @override
  String get errorIdeaStockMismatch => 'Saham di ide harus sama dengan saham yang disebut di tulisan.';

  @override
  String get ideaDirectionLabel => 'Arah';

  @override
  String get ideaHorizonLabel => 'Jangka';

  @override
  String ideaHorizonDays(int days) {
    return '$days hari bursa';
  }

  @override
  String get ideaTargetLabel => 'Target (opsional)';

  @override
  String get ideaStopLabel => 'Harga batas (opsional)';

  @override
  String ideaTickHint(int tick) {
    return 'Kelipatan $tick';
  }

  @override
  String get ideaRemove => 'Hapus ide';

  @override
  String get ideaProblemStock => 'Masukkan kode saham yang valid.';

  @override
  String ideaProblemPrice(int tick) {
    return 'Harga harus kelipatan $tick sesuai fraksi harga BEI.';
  }

  @override
  String get ideaProblemLevels => 'Harga batas harus berada di sisi berlawanan dengan target.';

  @override
  String get ideaInvalidDraft => 'Lengkapi ide terlebih dahulu.';

  @override
  String get ideaComposeNote =>
      'Pilih arah ide lewat Sentimen di bawah. Ide dinilai dari harga penutupan harian dan tidak bisa diubah setelah terbit.';

  @override
  String ideaOpenCount(int open, int max) {
    return '$open dari $max ide aktif';
  }

  @override
  String get ideaDisclaimer => 'Catatan pengguna, bukan rekomendasi investasi';

  @override
  String get ideaStatusPending => 'Menunggu harga acuan';

  @override
  String get ideaStatusOpen => 'Berjalan';

  @override
  String get ideaStatusTargetHit => 'Target tercapai';

  @override
  String get ideaStatusStopHit => 'Harga batas tersentuh';

  @override
  String get ideaStatusExpired => 'Jangka berakhir';

  @override
  String get ideaStatusClosed => 'Ditutup penulis';

  @override
  String get ideaStatusVoid => 'Tidak dinilai';

  @override
  String ideaVoidReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'post_removed': 'Postingannya sudah tidak tersedia.',
      'suspended': 'Saham tidak diperdagangkan cukup lama selama jangka ide.',
      'price_gap': 'Ada aksi korporasi atau lonjakan harga di luar batas auto rejection bursa.',
      'no_data': 'Data harga saham ini tidak tersedia.',
      'target_at_entry': 'Target sudah terlewati pada harga acuan.',
      'stop_at_entry': 'Harga batas sudah terlewati pada harga acuan.',
      'moderator': 'Dibatalkan moderator.',
      'author_closed': 'Ditutup penulis sebelum harga acuan ditetapkan.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get ideaTarget => 'Target';

  @override
  String get ideaStop => 'Batas';

  @override
  String ideaDaysProgress(int used, int total) {
    return 'Hari $used dari $total';
  }

  @override
  String get ideaEntry => 'Harga acuan';

  @override
  String get ideaLastClose => 'Penutupan terakhir';

  @override
  String get ideaResult => 'Harga hasil';

  @override
  String get ideaChange => 'Perubahan dari acuan';

  @override
  String get ideaCloseRequested => 'Ditutup pada harga penutupan hari bursa berikutnya.';

  @override
  String get ideaFollow => 'Ikuti ide';

  @override
  String get ideaFollowing => 'Mengikuti ide';

  @override
  String get ideaClose => 'Tutup ide';

  @override
  String get ideaCloseBody =>
      'Ide yang sudah berjalan ditutup pada harga penutupan hari bursa berikutnya. Ide yang belum punya harga acuan langsung tidak dinilai.';

  @override
  String get notifTypeIdea => 'Jejak ide';

  @override
  String notifIdeasFinished(int count) {
    return '$count ide selesai dinilai';
  }

  @override
  String get errorIdeasDisabled => 'Jejak ide belum diaktifkan.';

  @override
  String get errorInvalidIdea => 'Ide tidak valid. Periksa kembali isinya.';

  @override
  String get errorInvalidIdeaPrice => 'Target dan harga batas harus bilangan bulat sesuai fraksi harga BEI.';

  @override
  String get errorInvalidIdeaLevels =>
      'Target harus searah dengan ide dari harga terakhir, dan harga batas di sisi sebaliknya.';

  @override
  String get errorIdeaIndexNotAllowed => 'Jejak ide hanya untuk saham, bukan indeks.';

  @override
  String get errorIdeaStockNotMentioned => 'Sebutkan kode saham ide di isi postingan.';

  @override
  String get errorIdeaNewAccount => 'Akun baru belum bisa membuat ide.';

  @override
  String get errorIdeaStockExcluded => 'Saham ini tidak bisa dijadikan ide.';

  @override
  String get errorIdeaSpecialBoard => 'Saham di Papan Pemantauan Khusus tidak bisa dijadikan ide.';

  @override
  String get errorIdeaUnknownStock => 'Belum ada data harga untuk saham ini.';

  @override
  String get errorIdeaLimit => 'Batas ide aktif Anda sudah tercapai.';

  @override
  String get errorIdeaNotFound => 'Ide tidak ditemukan.';

  @override
  String get errorIdeaOwn => 'Anda tidak bisa mengikuti ide sendiri.';

  @override
  String get errorIdeaFinished => 'Ide ini sudah selesai.';

  @override
  String get errorIdeaFollowLimit => 'Batas ide yang Anda ikuti sudah tercapai.';

  @override
  String get sharedPostUnavailable => 'Post tidak tersedia';

  @override
  String get imageUnavailable => 'Gambar tidak tersedia';

  @override
  String get sharedPostLabel => 'Post';

  @override
  String get linkOpenTitle => 'Buka tautan?';

  @override
  String linkOpenBody(String domain) {
    return 'Anda akan membuka $domain di luar aplikasi. Pastikan Anda mempercayai situs ini.';
  }

  @override
  String get linkOpenAction => 'Buka';

  @override
  String get linkOpenFailed => 'Tautan tidak bisa dibuka.';

  @override
  String get botLabel => 'Bot';

  @override
  String slowModeBanner(int seconds) {
    return 'Slow mode: 1 pesan tiap $seconds detik';
  }

  @override
  String slowModeWait(int seconds) {
    return 'Tunggu $seconds dtk';
  }

  @override
  String get pinnedMessageLabel => 'Pesan disematkan';

  @override
  String dmRequestPendingSender(String name, int sent, int max) {
    return 'Pesan Anda masih berupa permintaan ($sent/$max). $name perlu menerimanya sebelum Anda bisa mengirim lebih banyak.';
  }

  @override
  String dmRequestPendingRecipient(String name) {
    return '$name mengirim permintaan pesan. Terima untuk membalas.';
  }

  @override
  String get moderatedContent => 'Konten yang dimoderasi';

  @override
  String get moderatedContentEmpty => 'Tidak ada konten Anda yang dimoderasi dalam 90 hari terakhir.';

  @override
  String get moderationRemoved => 'Dihapus moderator';

  @override
  String get stockCardSend => 'Kirim kartu saham/indeks';

  @override
  String get stockCardHint => 'Kode saham atau indeks, mis. BBCA, LQ45, SRI-KEHATI';

  @override
  String get stockCardAdd => 'Tambah';

  @override
  String get stockCardInvalid => 'Kode saham atau indeks tidak valid';

  @override
  String stockCardLimit(int count) {
    return 'Maksimal $count kode per pesan';
  }

  @override
  String get bannerOpen => 'Selengkapnya';

  @override
  String get readMore => 'Baca lebih lanjut';

  @override
  String get bannerDismiss => 'Tutup';

  @override
  String get promoPopupCta => 'Lihat';

  @override
  String get promoPopupLater => 'Nanti';

  @override
  String get promoPopupClose => 'Tutup promo';

  @override
  String get promoPopupLabel => 'Promo';

  @override
  String get draftsTitle => 'Draf postingan';

  @override
  String get draftsEmpty => 'Belum ada draf.';

  @override
  String get draftNoText => '(tanpa teks)';

  @override
  String get draftSaved => 'Draf tersimpan';

  @override
  String get draftSavedLocally => 'Draf tersimpan di perangkat ini';

  @override
  String get draftReplaced => 'Draf ini diperbarui di perangkat lain; versi terbaru dimuat.';

  @override
  String draftLimit(int count) {
    return 'Batas $count draf tercapai. Draf ini hanya tersimpan di perangkat ini.';
  }

  @override
  String notifMentionRoom(String name, String room) {
    return '$name menyebut Anda di $room';
  }

  @override
  String notifFollowedPost(String name) {
    return '$name membuat postingan baru';
  }

  @override
  String notifFollowedPostMany(String name, int count) {
    return '$name membuat $count postingan baru';
  }

  @override
  String get notifWatchlistDigest => 'Ringkasan pantauan';

  @override
  String notifWatchlistDigestBody(int count, String stocks, int others) {
    String _temp0 = intl.Intl.pluralLogic(others, locale: localeName, other: ', dan $others kode lainnya', zero: '');
    return '$count postingan baru tentang $stocks$_temp0';
  }

  @override
  String get notifTargetPost => 'Postingan';

  @override
  String get notifTargetComment => 'Komentar';

  @override
  String get notifTargetMessage => 'Pesan';

  @override
  String notifModerationHidden(String target) {
    return '$target Anda disembunyikan moderator';
  }

  @override
  String notifModerationRemoved(String target) {
    return '$target Anda dihapus moderator';
  }

  @override
  String get notifModerationAppealable => 'Ketuk untuk melihat detail dan mengajukan banding';

  @override
  String get notifModerationAppealed => 'Banding untuk konten ini sudah diajukan';

  @override
  String notifRoomMuted(String room) {
    return 'Anda dibisukan moderator di $room';
  }

  @override
  String notifRoomUnmuted(String room) {
    return 'Bisu Anda di $room dicabut';
  }

  @override
  String notifRoomMutedUntil(String time) {
    return 'Anda bisa mengirim pesan lagi setelah $time';
  }

  @override
  String get notifRoomUnmutedBody => 'Anda bisa mengirim pesan lagi di room ini';

  @override
  String get notifTypeFollowedPost => 'Postingan akun yang diikuti';

  @override
  String get notifTypeFollowedPostHint => 'Push bawaan mati';

  @override
  String get notifTypeWatchlistDigest => 'Ringkasan pantauan';

  @override
  String get notifTypeWatchlistDigestHint => 'Setiap hari pukul 17.05 WIB';

  @override
  String get notifTypeModeration => 'Moderasi';

  @override
  String get notifTypeModerationHint => 'Selalu tampil di aplikasi';

  @override
  String get roomModeratorBadge => 'Moderator';

  @override
  String get roomModeratorNotice => 'Anda moderator room ini. Tekan lama pesan anggota untuk aksi moderasi.';

  @override
  String get roomModHide => 'Sembunyikan pesan';

  @override
  String get roomModMute => 'Bisukan anggota';

  @override
  String get roomModEscalate => 'Eskalasi ke staf';

  @override
  String get roomModHideTitle => 'Sembunyikan pesan ini?';

  @override
  String get roomModHideBody =>
      'Pesan disembunyikan dari anggota lain. Staf meninjau setiap aksi moderator dan pengirim bisa mengajukan banding.';

  @override
  String roomModMuteTitle(String name) {
    return 'Bisukan $name di room ini';
  }

  @override
  String get roomModMuteBody =>
      'Anggota tetap bisa membaca room, tetapi tidak bisa mengirim pesan sampai waktu bisu berakhir.';

  @override
  String get roomModEscalateTitle => 'Eskalasi pesan ke staf';

  @override
  String get roomModEscalateBody =>
      'Pesan dikirim ke antrean laporan staf untuk ditinjau. Pesan tetap tampil sampai staf memutuskan.';

  @override
  String get roomModReason => 'Alasan';

  @override
  String get roomModDuration => 'Lama bisu';

  @override
  String get roomModNoteHint => 'Catatan untuk staf (opsional)';

  @override
  String roomModMinutes(int minutes) {
    return '$minutes menit';
  }

  @override
  String roomModHours(int hours) {
    return '$hours jam';
  }

  @override
  String get roomModHidden => 'Pesan disembunyikan';

  @override
  String roomModMuted(String name, String time) {
    return '$name dibisukan sampai $time';
  }

  @override
  String get roomModEscalated => 'Pesan dieskalasi ke staf';

  @override
  String roomModMemberMuted(String time) {
    return 'Dibisukan sampai $time';
  }

  @override
  String roomMutedBanner(String time) {
    return 'Moderator membisukan Anda di room ini sampai $time. Anda tetap bisa membaca pesan.';
  }

  @override
  String get roomMutedComposer => 'Anda sedang dibisukan di room ini';

  @override
  String get errorRoomMuted => 'Anda sedang dibisukan moderator di room ini.';

  @override
  String get errorNotRoomModerator => 'Anda bukan lagi moderator room ini.';

  @override
  String get errorRoomModeratorSuspended => 'Hak moderator Anda sedang ditangguhkan.';

  @override
  String get errorRoomModTarget => 'Akun resmi, moderator lain, dan pesan Anda sendiri tidak bisa dimoderasi.';

  @override
  String get errorAlreadyModerated => 'Aksi ini sudah dilakukan sebelumnya.';

  @override
  String get photo => 'Foto';

  @override
  String get replyOriginalMissing => 'Pesan yang dibalas tidak ditemukan.';

  @override
  String get pasteImageFailed => 'Gambar dari clipboard tidak bisa dikirim.';

  @override
  String get messageInfo => 'Info pesan';

  @override
  String get messageInfoRead => 'Dibaca';

  @override
  String get messageInfoDelivered => 'Terkirim';

  @override
  String get messageInfoReadBy => 'Dibaca oleh';

  @override
  String get messageInfoDeliveredTo => 'Terkirim ke';

  @override
  String get messageInfoNotYet => 'Belum';

  @override
  String get messageInfoTimeUnknown => 'Waktu tidak tercatat';

  @override
  String messageInfoPending(int count) {
    return '$count anggota belum menerima';
  }

  @override
  String messageInfoTime(String day, String time) {
    return '$day, $time';
  }

  @override
  String get messageInfoFailed => 'Info pesan tidak bisa dimuat.';

  @override
  String get copyMessage => 'Salin';

  @override
  String get messageCopied => 'Pesan disalin';

  @override
  String get moreActions => 'Lainnya';

  @override
  String get attachmentsTooMany => 'Maksimal 4 lampiran per pesan.';

  @override
  String get removeAttachment => 'Hapus lampiran';

  @override
  String get imageTooLarge => 'Gambar terlalu besar untuk dikirim.';

  @override
  String get imageDownload => 'Unduh';

  @override
  String get imageSaved => 'Gambar disimpan';

  @override
  String get imageSaveFailed => 'Gambar tidak bisa diunduh.';

  @override
  String get imageOpen => 'Lihat gambar';

  @override
  String get imagePrevious => 'Gambar sebelumnya';

  @override
  String get imageNext => 'Gambar berikutnya';

  @override
  String imageCounter(int index, int count) {
    return '$index dari $count';
  }

  @override
  String get imageZoomIn => 'Perbesar';

  @override
  String get imageZoomOut => 'Perkecil';

  @override
  String get imageRotate => 'Putar';

  @override
  String get imageActualSize => 'Ukuran pas layar';

  @override
  String get imageCopy => 'Salin gambar';

  @override
  String get imageCopied => 'Gambar disalin';

  @override
  String get imageCopyFailed => 'Gambar tidak bisa disalin.';

  @override
  String get imageReact => 'Beri reaksi';

  @override
  String get jumpToLatest => 'Ke pesan terbaru';

  @override
  String jumpToLatestUnread(int count) {
    return '$count pesan baru, ke pesan terbaru';
  }

  @override
  String get contactCall => 'Telepon';

  @override
  String get contactSendEmail => 'Kirim email';

  @override
  String get contactCopy => 'Salin';

  @override
  String get contactPhoneCopied => 'Nomor disalin';

  @override
  String get contactEmailCopied => 'Email disalin';

  @override
  String get helpTitle => 'Pusat Bantuan';

  @override
  String get helpSearchHint => 'Cari pertanyaan, misalnya: lupa PIN';

  @override
  String get helpSearchClear => 'Hapus pencarian';

  @override
  String helpCategoryCount(int count) {
    return '$count artikel';
  }

  @override
  String get helpEmpty => 'Belum ada artikel bantuan.';

  @override
  String helpSearchEmpty(String query) {
    return 'Tidak ada artikel yang cocok dengan “$query”.';
  }

  @override
  String get helpSearchSaved => 'Hasil dari Pusat Bantuan yang tersimpan.';

  @override
  String get helpOffline => 'Anda sedang offline. Menampilkan Pusat Bantuan yang tersimpan.';

  @override
  String helpUpdated(String date) {
    return 'Diperbarui $date';
  }

  @override
  String get helpWasHelpful => 'Apakah ini membantu?';

  @override
  String get helpYes => 'Ya';

  @override
  String get helpNo => 'Tidak';

  @override
  String get helpFeedbackThanks => 'Terima kasih atas masukan Anda.';

  @override
  String get helpFeedbackComment => 'Ceritakan lebih lanjut (opsional)';

  @override
  String get helpFeedbackSend => 'Kirim';

  @override
  String get helpFeedbackCommentSent => 'Komentar Anda sudah terkirim.';

  @override
  String get helpStillNeedHelp => 'Masih butuh bantuan?';

  @override
  String get helpChatCs => 'Chat CS';

  @override
  String get helpAttachments => 'Lampiran';

  @override
  String get helpAttachmentImage => 'Gambar';

  @override
  String helpAttachmentOpen(String name) {
    return 'Buka lampiran $name';
  }

  @override
  String get helpAttachmentOpenFailed => 'Lampiran tidak bisa dibuka. Coba lagi.';

  @override
  String get helpSuggestionsTitle => 'Mungkin ini membantu';

  @override
  String helpSuggestionsHint(String topic) {
    return 'Artikel untuk topik $topic. Bila belum terjawab, lanjutkan ke chat CS.';
  }

  @override
  String get helpContinueChat => 'Lanjut chat dengan CS';

  @override
  String get helpPickAnotherTopic => 'Pilih topik lain';

  @override
  String get errorHelpArticleNotFound => 'Artikel ini sudah tidak tersedia.';

  @override
  String get errorHelpQuery => 'Kata pencarian harus 2–100 karakter.';

  @override
  String get documentTypePdf => 'PDF';

  @override
  String get documentTypeWord => 'Word';

  @override
  String get documentTypeExcel => 'Excel';

  @override
  String get documentTypePowerPoint => 'PowerPoint';

  @override
  String get documentTypeCsv => 'CSV';

  @override
  String get documentTypeText => 'Teks';

  @override
  String get documentTypeOther => 'Dokumen';

  @override
  String get video => 'Video';

  @override
  String videoPlay(String duration) {
    return 'Putar video $duration';
  }

  @override
  String get videoOpenExternal => 'Buka di pemutar video';

  @override
  String get videoPlayFailed => 'Video tidak bisa diputar di sini. Coba lagi atau buka di pemutar video perangkat.';

  @override
  String get videoOpenFailed => 'Video tidak bisa dibuka. Coba lagi.';

  @override
  String get videoDownload => 'Unduh video';

  @override
  String get videoSaved => 'Video disimpan.';

  @override
  String get videoDownloadFailed => 'Video tidak bisa diunduh. Coba lagi.';

  @override
  String get videoPause => 'Jeda';

  @override
  String get videoResume => 'Putar';

  @override
  String get attachmentChecking => 'Memeriksa file…';

  @override
  String get composeAttachFiles => 'Lampirkan foto, video, atau dokumen';

  @override
  String get attachmentGroupImages => 'Foto';

  @override
  String get attachmentGroupVideos => 'Video';

  @override
  String get attachmentGroupDocuments => 'Dokumen';

  @override
  String attachmentFormatRejected(String name, String formats) {
    return '$name tidak bisa dikirim. Format yang diterima: $formats.';
  }

  @override
  String attachmentFileTooLarge(String name, String limit) {
    return '$name terlalu besar. Batasnya $limit.';
  }

  @override
  String get heicUnsupported =>
      'Foto HEIC belum bisa diubah ke JPEG di perangkat ini. Simpan foto sebagai JPEG, lalu kirim lagi.';

  @override
  String get errorAttachmentTooLarge => 'Lampiran melebihi batas ukuran untuk chat ini.';

  @override
  String get errorAttachmentTooLong => 'Video melebihi batas durasi. Kirim video yang lebih pendek.';

  @override
  String get errorKindDisabled => 'Jenis lampiran ini sedang tidak diterima di chat CS.';

  @override
  String get errorPolicyUnavailable => 'Daftar format lampiran belum bisa dimuat. Coba lagi sebentar lagi.';

  @override
  String get errorOfficeMacro =>
      'Dokumen berisi makro dan ditolak demi keamanan. Simpan ulang sebagai .docx, .xlsx, atau .pptx tanpa makro.';

  @override
  String get errorOfficeUnsafe => 'Dokumen berisi objek tertanam yang tidak aman sehingga ditolak.';

  @override
  String get errorArchiveBomb =>
      'Isi dokumen tidak wajar (terlalu banyak atau terlalu besar saat dibuka) sehingga ditolak.';

  @override
  String get errorInvalidText => 'File teks atau CSV harus memakai UTF-8 dan tidak boleh berisi data biner.';

  @override
  String get errorInvalidVideo => 'Video rusak atau formatnya tidak didukung. Gunakan MP4 (H.264), MOV, atau WebM.';

  @override
  String get errorVideoTooLong => 'Video terlalu panjang. Potong videonya, lalu kirim lagi.';

  @override
  String get errorMalwareDetected => 'File ditolak karena pemindai antivirus mendeteksi isi berbahaya.';

  @override
  String get errorScannerUnavailable => 'Pemeriksaan file sedang tidak tersedia. Coba kirim lagi sebentar lagi.';

  @override
  String supportQueueEta(int minutes) {
    return 'Perkiraan menunggu ± $minutes menit';
  }

  @override
  String get supportIntakeTitle => 'Sebelum mulai chat';

  @override
  String get supportIntakeHint => 'Jawab beberapa pertanyaan singkat agar CS bisa langsung membantu.';

  @override
  String get supportIntakeSubmit => 'Mulai chat';

  @override
  String get supportIntakeOptional => 'opsional';

  @override
  String get supportIntakePickDate => 'Pilih tanggal';

  @override
  String get supportIntakeRequired => 'Wajib diisi.';

  @override
  String supportIntakeTooLong(int max) {
    return 'Maksimal $max karakter.';
  }

  @override
  String get supportIntakeNumber => 'Isi dengan angka, misalnya 1500 atau 12,5.';

  @override
  String get supportIntakeDate => 'Pilih tanggal yang valid.';

  @override
  String get supportIntakeChoice => 'Pilih salah satu.';

  @override
  String get errorIntakeRequired => 'Lengkapi dulu pertanyaan yang wajib diisi.';

  @override
  String get errorInvalidIntakeAnswers => 'Ada jawaban yang belum sesuai. Periksa lagi isian Anda.';

  @override
  String get supportIncidentInfo => 'Info layanan';

  @override
  String get supportIncidentWarning => 'Gangguan layanan';

  @override
  String get supportIncidentCritical => 'Gangguan serius';

  @override
  String get supportIncidentMore => 'Selengkapnya';

  @override
  String get supportIncidentDismiss => 'Tutup pemberitahuan';

  @override
  String get supportLeaveMessage => 'Tinggalkan pesan';

  @override
  String get supportLeaveMessageTitle => 'CS sedang di luar jam layanan';

  @override
  String get supportLeaveMessageHint => 'Tinggalkan pesan sekarang. Tiket Anda tercatat dan dibalas saat layanan buka.';

  @override
  String get supportLeaveMessageArticles => 'Sambil menunggu, artikel ini mungkin menjawab pertanyaan Anda.';

  @override
  String get supportSurveyReasons => 'Apa yang kurang?';

  @override
  String get supportSurveyReasonsHint => 'Boleh pilih lebih dari satu.';

  @override
  String get supportRateBad => 'Kurang puas';

  @override
  String get supportRateOkay => 'Biasa saja';

  @override
  String get supportRateGood => 'Puas';

  @override
  String get supportReplySuggestions => 'Saran balasan';

  @override
  String get supportTranscriptDownload => 'Unduh transkrip';

  @override
  String get supportTranscriptSaved => 'Transkrip disimpan.';

  @override
  String get supportTranscriptTitle => 'Transkrip chat CS';

  @override
  String get supportTranscriptTicket => 'Tiket';

  @override
  String get supportTranscriptTopic => 'Topik';

  @override
  String get supportTranscriptCreated => 'Dibuat';

  @override
  String get supportTranscriptResolved => 'Selesai';

  @override
  String get supportTranscriptClosed => 'Ditutup';

  @override
  String get supportTranscriptCustomer => 'Anda';

  @override
  String get supportTranscriptAgent => 'CS';

  @override
  String get supportTranscriptSystem => 'Sistem';

  @override
  String get supportTranscriptDeleted => '(pesan dihapus)';

  @override
  String get supportTranscriptAttachments => 'Lampiran';

  @override
  String get supportTranscriptEmpty => '(belum ada pesan)';

  @override
  String get supportTranscriptFilePrefix => 'transkrip';

  @override
  String get errorTicketActive => 'Transkrip tersedia setelah tiket selesai.';

  @override
  String get errorSurveyChanged => 'Survei baru saja diperbarui. Tutup dialog lalu beri nilai lagi.';

  @override
  String get guestSupportEntry => 'Tidak bisa masuk? Hubungi CS';

  @override
  String get guestSupportTitle => 'Hubungi CS';

  @override
  String get guestSupportFormTitle => 'Tidak bisa masuk ke akun?';

  @override
  String get guestSupportFormHint => 'Ceritakan masalahnya tanpa perlu login. CS membalas di halaman ini.';

  @override
  String get guestSupportSecurityTitle => 'Jaga keamanan akun Anda';

  @override
  String get guestSupportSecurityNote =>
      'CS tidak pernah meminta password, PIN, atau OTP. Reset password/PIN hanya dikirim ke email yang terdaftar di akun Anda.';

  @override
  String get guestSupportName => 'Nama lengkap';

  @override
  String get guestSupportLoginId => 'Login ID';

  @override
  String get guestSupportLoginIdHint => 'Huruf besar, misalnya BUDI01';

  @override
  String get guestSupportProblem => 'Masalah yang dialami';

  @override
  String get guestSupportDescription => 'Ceritakan masalahnya';

  @override
  String get guestSupportDescriptionHint =>
      'Misalnya: lupa PIN setelah ganti HP. Jangan tulis password, PIN, atau OTP.';

  @override
  String get guestSupportSubmit => 'Kirim pengaduan';

  @override
  String get guestSupportNameRequired => 'Isi nama Anda.';

  @override
  String guestSupportNameLength(int min, int max) {
    return 'Nama $min–$max karakter.';
  }

  @override
  String guestSupportLoginIdInvalid(int max) {
    return 'Login ID hanya boleh huruf A–Z, angka, titik, garis bawah, @, dan tanda hubung (maks. $max karakter).';
  }

  @override
  String get guestSupportProblemRequired => 'Pilih jenis masalah.';

  @override
  String get guestSupportDescriptionRequired => 'Ceritakan masalahnya.';

  @override
  String guestSupportDescriptionLength(int min, int max) {
    return 'Ceritakan masalahnya ($min–$max karakter).';
  }

  @override
  String guestSupportTicket(String number) {
    return 'Pengaduan #$number';
  }

  @override
  String get guestSupportEnd => 'Akhiri';

  @override
  String get guestSupportEndConfirm => 'Akhiri pengaduan ini? Percakapan tidak bisa dibuka lagi dari perangkat ini.';

  @override
  String get guestSupportReconnecting => 'Koneksi terputus. Mencoba lagi…';

  @override
  String guestSupportSessionSaved(String time) {
    return 'Anda bisa kembali ke percakapan ini sampai $time.';
  }

  @override
  String guestSupportSessionMemory(String time) {
    return 'Biarkan aplikasi tetap terbuka: percakapan ini hilang bila aplikasi ditutup. Sesi berlaku sampai $time.';
  }

  @override
  String get guestSupportAttachment => 'Lampiran bisa dibuka setelah Anda masuk ke aplikasi.';

  @override
  String guestSupportEndedResolved(String number) {
    return 'Pengaduan #$number sudah selesai. Bila masih perlu bantuan, buat pengaduan baru.';
  }

  @override
  String guestSupportEndedClosed(String number) {
    return 'Pengaduan #$number sudah ditutup. Bila masih perlu bantuan, buat pengaduan baru.';
  }

  @override
  String get guestSupportEndedExpired => 'Sesi pengaduan sudah berakhir. Silakan buat pengaduan baru.';

  @override
  String guestSupportEndedByYou(String number) {
    return 'Anda sudah mengakhiri pengaduan #$number.';
  }

  @override
  String get guestSupportNew => 'Buat pengaduan baru';

  @override
  String get guestSupportDisabled =>
      'Pengaduan tanpa login sedang tidak tersedia. Silakan coba lagi nanti atau hubungi kantor cabang.';

  @override
  String get guestErrorRateLimited => 'Terlalu banyak pengaduan dari perangkat ini. Coba lagi nanti.';

  @override
  String get guestErrorLoginLimit =>
      'Pengaduan untuk Login ID ini sudah banyak hari ini. Coba lagi besok atau hubungi kantor cabang.';

  @override
  String get guestErrorMessageRate => 'Terlalu banyak pesan. Tunggu sebentar lalu kirim lagi.';

  @override
  String get guestErrorTicketNotActive => 'Pengaduan ini sudah selesai. Buat pengaduan baru bila masih perlu bantuan.';

  @override
  String get guestErrorSessionExpired => 'Sesi pengaduan sudah berakhir. Silakan buat pengaduan baru.';

  @override
  String guestErrorInvalidMessage(int max) {
    return 'Pesan 1–$max karakter.';
  }

  @override
  String get feedForYou => 'Untuk Anda';

  @override
  String get feedTop => 'Teratas';

  @override
  String get feedMedia => 'Grafik & media';

  @override
  String get feedOfficial => 'Resmi';

  @override
  String get feedForYouEmpty => 'Belum ada rekomendasi. Ikuti akun, saham, atau indeks agar feed ini makin pas.';

  @override
  String get feedOfficialEmpty => 'Belum ada post dari akun resmi.';

  @override
  String get feedMediaEmpty => 'Belum ada grafik atau gambar di sini.';

  @override
  String get feedWatchlistEmpty => 'Belum ada diskusi untuk saham atau indeks di watchlist Anda.';

  @override
  String get whoToFollow => 'Akun untuk diikuti';

  @override
  String get whoToFollowEmpty => 'Belum ada saran akun saat ini.';

  @override
  String followedByMutual(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diikuti $count akun yang Anda ikuti',
      one: 'Diikuti 1 akun yang Anda ikuti',
    );
    return '$_temp0';
  }

  @override
  String get officialAccount => 'Akun resmi';

  @override
  String get marketMoodTitle => 'Mood pasar';

  @override
  String get marketMoodBullish => 'Cenderung bullish';

  @override
  String get marketMoodBearish => 'Cenderung bearish';

  @override
  String get marketMoodMixed => 'Berimbang';

  @override
  String postsToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count post hari ini',
      one: '1 post hari ini',
      zero: 'Belum ada post hari ini',
    );
    return '$_temp0';
  }

  @override
  String bullishShare(int pct) {
    return '$pct% bullish';
  }

  @override
  String viewAllComments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lihat semua $count komentar',
      one: 'Lihat 1 komentar',
    );
    return '$_temp0';
  }

  @override
  String get composeQuickImage => 'Gambar';

  @override
  String get composeQuickPoll => 'Polling';

  @override
  String get composeQuickCashtag => 'Saham/Indeks';

  @override
  String get groupEventYou => 'Anda';

  @override
  String get groupEventYouObject => 'Anda';

  @override
  String groupEventAdded(String actor, String targets) {
    return '$actor menambahkan $targets';
  }

  @override
  String groupEventMore(String names, int count) {
    return '$names dan $count lainnya';
  }

  @override
  String groupEventRemoved(String actor, String target) {
    return '$actor mengeluarkan $target';
  }

  @override
  String groupEventLeft(String actor) {
    return '$actor keluar';
  }

  @override
  String groupEventLeftNewOwner(String actor, String owner) {
    return '$actor keluar. $owner sekarang pemilik grup';
  }

  @override
  String groupEventPromoted(String actor, String target) {
    return '$actor menjadikan $target admin';
  }

  @override
  String groupEventDemoted(String actor, String target) {
    return '$actor mencabut status admin $target';
  }

  @override
  String groupEventOwnerChanged(String actor, String target) {
    return '$actor menjadikan $target pemilik grup';
  }

  @override
  String groupEventRenamed(String actor, String name) {
    return '$actor mengubah nama grup menjadi \"$name\"';
  }

  @override
  String groupEventDescriptionChanged(String actor) {
    return '$actor mengubah deskripsi grup';
  }

  @override
  String groupEventDescriptionRemoved(String actor) {
    return '$actor menghapus deskripsi grup';
  }

  @override
  String groupEventPhotoChanged(String actor) {
    return '$actor mengubah foto grup';
  }

  @override
  String groupEventPhotoRemoved(String actor) {
    return '$actor menghapus foto grup';
  }

  @override
  String groupEventOnlyAdminsSend(String actor) {
    return '$actor mengizinkan hanya admin mengirim pesan';
  }

  @override
  String groupEventAllSend(String actor) {
    return '$actor mengizinkan semua anggota mengirim pesan';
  }

  @override
  String groupEventOnlyAdminsEdit(String actor) {
    return '$actor mengizinkan hanya admin mengubah info grup';
  }

  @override
  String groupEventAllEdit(String actor) {
    return '$actor mengizinkan semua anggota mengubah info grup';
  }

  @override
  String get groupInfo => 'Info grup';

  @override
  String get groupDescription => 'Deskripsi';

  @override
  String get groupDescriptionEmpty => 'Belum ada deskripsi grup';

  @override
  String get groupEditInfo => 'Ubah info grup';

  @override
  String get groupChangePhoto => 'Ganti foto grup';

  @override
  String get groupRemovePhoto => 'Hapus foto grup';

  @override
  String get groupSettings => 'Pengaturan grup';

  @override
  String get groupOnlyAdminsSend => 'Hanya admin yang bisa mengirim pesan';

  @override
  String get groupOnlyAdminsEdit => 'Hanya admin yang bisa mengubah info grup';

  @override
  String get groupAddMembers => 'Tambah anggota';

  @override
  String get groupAdd => 'Tambah';

  @override
  String get groupRoleOwner => 'Pemilik grup';

  @override
  String get groupRoleAdmin => 'Admin';

  @override
  String get groupMakeAdmin => 'Jadikan admin';

  @override
  String get groupDismissAdmin => 'Cabut status admin';

  @override
  String get groupRemoveMember => 'Keluarkan dari grup';

  @override
  String get groupMakeOwner => 'Jadikan pemilik grup';

  @override
  String get groupViewProfile => 'Lihat profil';

  @override
  String groupRemoveConfirm(String name) {
    return 'Keluarkan $name dari grup?';
  }

  @override
  String groupMakeOwnerConfirm(String name) {
    return 'Jadikan $name pemilik grup? Anda akan menjadi admin.';
  }

  @override
  String get groupLeave => 'Keluar dari grup';

  @override
  String get groupLeaveConfirm => 'Keluar dari grup ini?';

  @override
  String get groupAdminsOnlyNotice => 'Hanya admin yang bisa mengirim pesan di grup ini.';

  @override
  String get groupRemovedNotice => 'Anda bukan lagi anggota grup ini.';

  @override
  String get errorGroupAdminsOnly => 'Hanya admin yang bisa mengirim pesan di grup ini.';

  @override
  String get errorGroupAdminsOnlyEdit => 'Hanya admin yang bisa mengubah info grup.';

  @override
  String get errorGroupMemberNotFound => 'Orang ini bukan lagi anggota grup.';

  @override
  String notifTypeWatchlistDigestHintAt(String hour, String minute) {
    return 'Setiap hari pukul $hour.$minute WIB';
  }

  @override
  String get followBack => 'Ikuti balik';

  @override
  String get followersEmpty => 'Belum ada pengikut.';

  @override
  String get followingEmpty => 'Belum mengikuti siapa pun.';

  @override
  String get indexLabel => 'Indeks';

  @override
  String indexFeedEmpty(String code) {
    return 'Belum ada diskusi tentang \$$code.';
  }

  @override
  String indexAliases(String aliases) {
    return 'Juga ditulis $aliases';
  }

  @override
  String get indexRoomClosed => 'Room ditutup';

  @override
  String get indexListEmpty => 'Belum ada indeks.';

  @override
  String indexBullishPct(int pct) {
    return '$pct% bullish';
  }

  @override
  String get errorRoomDisabled => 'Room diskusi untuk kode ini sedang ditutup.';

  @override
  String get errorFeedFilter => 'Tab feed ini sedang tidak tersedia.';

  @override
  String get pinChat => 'Sematkan chat';

  @override
  String get unpinChat => 'Lepas sematan';

  @override
  String get errorPinLimit => 'Batas chat yang disematkan sudah tercapai. Lepas sematan chat lain terlebih dahulu.';

  @override
  String get hideChat => 'Hapus chat';

  @override
  String get hideChatConfirm => 'Chat dan riwayatnya akan dihapus dari perangkat Anda. Anggota lain tidak terpengaruh.';

  @override
  String get deleteGroup => 'Hapus grup';

  @override
  String get deleteGroupConfirm => 'Grup akan dihapus untuk semua anggota dan tidak bisa dikembalikan.';

  @override
  String get chatHiddenNotice => 'Chat ini sudah dihapus dari daftar Anda.';

  @override
  String get groupDeletedNotice => 'Grup ini sudah dihapus.';

  @override
  String groupDeletedBy(String name) {
    return '$name menghapus grup ini.';
  }

  @override
  String get editingMessage => 'Mengedit pesan';

  @override
  String get cancelEdit => 'Batal edit';

  @override
  String get errorCannotHideSupport => 'Chat CS tidak bisa dihapus.';

  @override
  String get errorNotGroup => 'Hanya grup yang bisa dihapus.';

  @override
  String get errorSupportMessageLocked => 'Pesan di chat CS tidak bisa diubah atau dihapus.';

  @override
  String get errorNotEditable => 'Pesan ini tidak bisa diedit.';

  @override
  String get errorEditWindowClosed => 'Batas waktu edit pesan sudah lewat.';

  @override
  String get chatLeftNotice => 'Anda sudah keluar dari chat ini.';

  @override
  String get tradeShareTitle => 'Berbagi aktivitas trade';

  @override
  String get tradeShareIntro =>
      'Pelanggan Anda menerima notifikasi saat order Anda selesai (match). Informasi ini bukan rekomendasi dan tidak ada order otomatis.';

  @override
  String get tradeShareUnavailable => 'Fitur berbagi trade sedang tidak tersedia.';

  @override
  String get tradeShareStatusNone => 'Belum mengajukan';

  @override
  String get tradeShareStatusPending => 'Menunggu peninjauan';

  @override
  String get tradeShareStatusActive => 'Aktif';

  @override
  String get tradeShareStatusPaused => 'Dijeda';

  @override
  String get tradeShareStatusSuspended => 'Ditangguhkan';

  @override
  String get tradeShareStatusRejected => 'Ditolak';

  @override
  String get tradeShareStatusRevoked => 'Dicabut';

  @override
  String get tradeShareStatusWithdrawn => 'Dihentikan';

  @override
  String get tradeShareHintNone => 'Ajukan untuk membagikan trade yang sudah match ke pelanggan Anda.';

  @override
  String get tradeShareHintPending => 'Pengajuan Anda sedang ditinjau Kepatuhan.';

  @override
  String tradeShareHintActive(int minutes) {
    return 'Trade Anda dibagikan ke pelanggan $minutes menit setelah match.';
  }

  @override
  String get tradeShareHintPaused =>
      'Pembagian dijeda. Pelanggan tetap tercatat dan menerima lagi saat Anda melanjutkan.';

  @override
  String get tradeShareHintPausedSystem => 'Dijeda otomatis karena tidak ada rekening yang bisa dibagikan.';

  @override
  String get tradeShareHintSuspended => 'Ditangguhkan Kepatuhan. Anda belum bisa melanjutkan sendiri.';

  @override
  String get tradeShareHintRejected => 'Pengajuan Anda ditolak.';

  @override
  String get tradeShareHintRevoked => 'Izin berbagi trade Anda dicabut.';

  @override
  String get tradeShareHintWithdrawn => 'Anda sudah berhenti membagikan trade.';

  @override
  String tradeShareSuspendedUntil(String date) {
    return 'Ditangguhkan sampai $date.';
  }

  @override
  String tradeShareReason(String reason) {
    return 'Alasan: $reason';
  }

  @override
  String tradeShareCooldown(String date) {
    return 'Anda bisa mengajukan lagi mulai $date.';
  }

  @override
  String get tradeShareChecks => 'Syarat pengajuan';

  @override
  String get tradeShareCheckFeature => 'Fitur berbagi trade aktif';

  @override
  String get tradeShareCheckPilot => 'Terdaftar di program pilot';

  @override
  String get tradeShareCheckPilotHint => 'Saat ini pengajuan hanya untuk nasabah undangan.';

  @override
  String get tradeShareCheckProfile => 'Profil nasabah biasa';

  @override
  String get tradeShareCheckProfileHint => 'Akun tamu, akun resmi, dan akun staf tidak bisa mengajukan.';

  @override
  String get tradeShareCheckSanction => 'Tidak sedang dalam sanksi moderasi';

  @override
  String get tradeShareCheckSanctionHint => 'Tunggu sampai sanksi moderasi Anda berakhir.';

  @override
  String get tradeShareCheckAge => 'Umur profil memenuhi syarat';

  @override
  String get tradeShareCheckAgeHint => 'Profil komunitas Anda belum cukup lama.';

  @override
  String get tradeShareCheckCooldown => 'Tidak dalam masa tunggu';

  @override
  String get tradeShareCheckAccount => 'Punya rekening tertaut yang aktif';

  @override
  String tradeShareCheckAccountHint(String host) {
    return 'Masuk ke fitur komunitas dari aplikasi $host dengan rekening Anda.';
  }

  @override
  String get tradeShareCheckTerms => 'Syarat & Ketentuan tersedia';

  @override
  String get tradeShareCheckTermsHint => 'Syarat & Ketentuan belum diterbitkan.';

  @override
  String get tradeShareAccounts => 'Rekening yang dibagikan';

  @override
  String get tradeShareAccountsHint => 'Hanya rekening aktif yang bisa dipilih.';

  @override
  String get tradeShareAccountActive => 'Aktif';

  @override
  String get tradeShareAccountUnlinked => 'Tidak tertaut lagi';

  @override
  String get tradeShareAccountExpired => 'Kedaluwarsa';

  @override
  String get tradeShareAccountSharedLink => 'Tertaut ke profil lain';

  @override
  String get tradeShareAccountExcluded => 'Tidak boleh dibagikan';

  @override
  String get tradeShareShowPrice => 'Tampilkan harga';

  @override
  String get tradeShareShowLot => 'Tampilkan lot';

  @override
  String get tradeShareShowLotHint => 'Lot memperlihatkan besar posisi Anda.';

  @override
  String get tradeShareForcedHidden => 'Disembunyikan oleh Kepatuhan';

  @override
  String get tradeShareDelay => 'Jeda notifikasi';

  @override
  String tradeShareDelayHint(int minutes) {
    return 'Notifikasi dikirim paling cepat $minutes menit setelah trade.';
  }

  @override
  String tradeShareMinutes(int count) {
    return '$count menit';
  }

  @override
  String get tradeShareSubscribeMode => 'Mode langganan';

  @override
  String get tradeShareModeAuto => 'Otomatis';

  @override
  String get tradeShareModeApproval => 'Perlu persetujuan';

  @override
  String get tradeShareModeApprovalHint => 'Anda menyetujui atau menolak setiap permintaan langganan.';

  @override
  String get tradeSharePreview => 'Pratinjau notifikasi';

  @override
  String tradeSharePreviewBuy(String name, String stock) {
    return '$name membeli \$$stock';
  }

  @override
  String tradeSharePreviewSell(String name, String stock) {
    return '$name menjual \$$stock';
  }

  @override
  String tradeShareLots(String lots) {
    return '$lots lot';
  }

  @override
  String tradeShareLotsOf(String lots, String total) {
    return '$lots dari $total lot';
  }

  @override
  String get tradeSharePartial => 'sebagian';

  @override
  String get tradeShareTerms => 'Syarat & Ketentuan Berbagi Trade';

  @override
  String get tradeShareReadTerms => 'Baca S&K';

  @override
  String get tradeShareAcceptTerms => 'Saya sudah membaca dan menyetujui Syarat & Ketentuan Berbagi Trade';

  @override
  String get tradeShareSubmit => 'Ajukan';

  @override
  String get tradeShareSave => 'Simpan perubahan';

  @override
  String get tradeSharePause => 'Jeda';

  @override
  String get tradeShareResume => 'Lanjutkan';

  @override
  String get tradeShareWithdraw => 'Berhenti membagikan';

  @override
  String get tradeShareWithdrawConfirm =>
      'Berhenti membagikan trade? Semua langganan berakhir dan Anda perlu mengajukan ulang untuk membagikan lagi.';

  @override
  String get tradeShareScopeTitle => 'Ubah cakupan data?';

  @override
  String get tradeShareScopeConfirm =>
      'Perubahan rekening, harga, atau lot mengubah data yang dilihat pelanggan. Perubahan dicatat dan berlaku untuk order berikutnya.';

  @override
  String get tradeShareConfirm => 'Ya, ubah';

  @override
  String get tradeShareSubmitted => 'Pengajuan terkirim. Menunggu peninjauan.';

  @override
  String get tradeShareSaved => 'Pengaturan disimpan.';

  @override
  String get tradeShareMySubscribers => 'Pelanggan saya';

  @override
  String tradeShareSubscriberCounts(int active, int pending) {
    return '$active aktif · $pending menunggu';
  }

  @override
  String get tradeShareBadge => 'Membagikan trade';

  @override
  String get tradeBellSubscribe => 'Notifikasi trade';

  @override
  String get tradeBellPending => 'Menunggu persetujuan';

  @override
  String get tradeBellActive => 'Berlangganan';

  @override
  String get tradeBellMuted => 'Dibisukan';

  @override
  String get tradeBellUnavailable => 'Notifikasi trade tidak tersedia';

  @override
  String get tradeMute => 'Bisukan notifikasi trade';

  @override
  String get tradeUnmute => 'Aktifkan notifikasi trade';

  @override
  String get tradeUnsubscribe => 'Berhenti berlangganan';

  @override
  String get tradeCancelRequest => 'Batalkan permintaan';

  @override
  String tradeUnsubscribeConfirm(String name) {
    return 'Berhenti menerima notifikasi trade dari $name?';
  }

  @override
  String get tradeRequestSent => 'Permintaan dikirim. Menunggu persetujuan trader.';

  @override
  String tradeSubscribed(String name) {
    return 'Anda akan menerima notifikasi trade dari $name.';
  }

  @override
  String get tradeRiskTitle => 'Pernyataan risiko';

  @override
  String get tradeRiskAccept =>
      'Saya mengerti bahwa informasi ini bukan rekomendasi dan keputusan investasi sepenuhnya tanggung jawab saya';

  @override
  String get tradeRiskSubscribe => 'Setuju & berlangganan';

  @override
  String get tradeNotSharingNow => 'Trader ini sedang tidak membagikan trade.';

  @override
  String get tradeBlockedSelf => 'Anda tidak bisa berlangganan diri sendiri.';

  @override
  String get tradeBlockedNotCustomer => 'Hanya nasabah yang bisa berlangganan.';

  @override
  String tradeBlockedNoAccount(String host) {
    return 'Tautkan rekening $host Anda untuk berlangganan.';
  }

  @override
  String get tradeBlockedSanctioned => 'Akun Anda sedang dalam sanksi.';

  @override
  String get tradeBlockedBlocked => 'Tidak tersedia untuk akun ini.';

  @override
  String get tradeBlockedNotFollowing => 'Ikuti trader ini untuk berlangganan notifikasi trade.';

  @override
  String get tradeBlockedRisk => 'Pernyataan risiko belum tersedia.';

  @override
  String get tradeSubscriptionsTitle => 'Langganan trade';

  @override
  String get tradeSubscriptionsEmpty => 'Anda belum berlangganan trader mana pun.';

  @override
  String get tradeActivityFeed => 'Aktivitas trade';

  @override
  String get tradeActivityEmpty => 'Belum ada aktivitas trade.';

  @override
  String get tradeActivityTitle => 'Detail aktivitas trade';

  @override
  String get tradeActivityDisclaimer =>
      'Informasi ini bukan rekomendasi. Keputusan investasi sepenuhnya tanggung jawab Anda.';

  @override
  String get tradeSideBuy => 'Beli';

  @override
  String get tradeSideSell => 'Jual';

  @override
  String get tradeActivitySide => 'Transaksi';

  @override
  String get tradeActivityStock => 'Saham';

  @override
  String get tradeActivityVolume => 'Volume';

  @override
  String get tradeActivityPrice => 'Harga';

  @override
  String get tradeActivityTime => 'Selesai';

  @override
  String get tradeActivityHidden => 'Disembunyikan trader';

  @override
  String get tradeActivityPartial => 'Terisi sebagian';

  @override
  String get tradeActivityAdditional => 'Tambahan dari order yang sudah dilaporkan';

  @override
  String tradeOpenStock(String stock) {
    return 'Buka \$$stock';
  }

  @override
  String get tradeSubscribersTitle => 'Pelanggan trade';

  @override
  String get tradeSubscribersRequests => 'Permintaan';

  @override
  String get tradeSubscribersActive => 'Pelanggan';

  @override
  String get tradeSubscribersEmpty => 'Belum ada pelanggan.';

  @override
  String get tradeRequestsEmpty => 'Tidak ada permintaan langganan.';

  @override
  String get tradeApprove => 'Setujui';

  @override
  String get tradeDecline => 'Tolak';

  @override
  String get tradeRemoveSubscriber => 'Keluarkan';

  @override
  String tradeRemoveSubscriberConfirm(String name) {
    return 'Keluarkan $name dari pelanggan trade Anda?';
  }

  @override
  String tradeRequestExpires(String date) {
    return 'Kedaluwarsa $date';
  }

  @override
  String tradeSubscribedSince(String date) {
    return 'Berlangganan sejak $date';
  }

  @override
  String get notifTypeTradeActivity => 'Aktivitas trade';

  @override
  String get notifTypeTradeActivityHint => 'Trade dari trader yang Anda langgan';

  @override
  String get notifTypeTradeShare => 'Berbagi trade';

  @override
  String get notifTypeTradeShareHint => 'Status pengajuan dan permintaan langganan';

  @override
  String get notifFilterAll => 'Semua';

  @override
  String get notifFilterTrade => 'Trade';

  @override
  String get notifTradeEmpty => 'Belum ada notifikasi trade.';

  @override
  String get notifTradeApproved => 'Pengajuan berbagi trade disetujui';

  @override
  String get notifTradeApprovedBody => 'Pelanggan Anda kini menerima notifikasi trade Anda.';

  @override
  String get notifTradeRejected => 'Pengajuan berbagi trade ditolak';

  @override
  String get notifTradeSuspended => 'Berbagi trade ditangguhkan';

  @override
  String get notifTradeRevoked => 'Izin berbagi trade dicabut';

  @override
  String get notifTradeReinstated => 'Berbagi trade aktif kembali';

  @override
  String get notifTradeAutoPaused => 'Berbagi trade dijeda';

  @override
  String get notifTradeAutoPausedBody => 'Tidak ada rekening yang bisa dibagikan.';

  @override
  String get notifTradeAutoResumed => 'Berbagi trade aktif kembali';

  @override
  String get notifTradeAutoResumedBody => 'Rekening Anda tertaut kembali.';

  @override
  String notifTradeRequest(String name) {
    return '$name ingin berlangganan trade Anda';
  }

  @override
  String get notifTradeRequestBody => 'Ketuk untuk menyetujui atau menolak.';

  @override
  String notifTradeRequestApproved(String name) {
    return '$name menyetujui langganan trade Anda';
  }

  @override
  String get notifTradeUpdate => 'Pembaruan berbagi trade';

  @override
  String get errorTradeNotEligible => 'Anda belum memenuhi syarat berbagi trade.';

  @override
  String get errorTradeTermsOutdated => 'Syarat & Ketentuan sudah diperbarui. Baca dan setujui lagi.';

  @override
  String get errorTradeAlreadyApplied => 'Pengajuan Anda masih berjalan.';

  @override
  String get errorTradeNotSharing => 'Anda belum terdaftar sebagai trader.';

  @override
  String get errorTradeNotActive => 'Berbagi trade tidak sedang aktif.';

  @override
  String get errorTradeNotPaused => 'Berbagi trade tidak sedang dijeda.';

  @override
  String get errorTradeNoAccounts => 'Tidak ada rekening aktif yang bisa dibagikan.';

  @override
  String get errorTradeAccountsRequired => 'Pilih minimal satu rekening.';

  @override
  String get errorTradeAccountNotEligible => 'Ada rekening yang tidak bisa dibagikan.';

  @override
  String get errorTradeInvalidDelay => 'Jeda di luar batas yang diizinkan.';

  @override
  String get errorTradeRiskOutdated => 'Pernyataan risiko sudah diperbarui. Baca dan setujui lagi.';

  @override
  String get errorTradeAlreadySubscribed => 'Anda sudah berlangganan trader ini.';

  @override
  String get errorTradeSubscriptionLimit => 'Anda sudah mencapai batas jumlah trader yang dilanggan.';

  @override
  String get errorTradeSubscriptionNotFound => 'Langganan tidak ditemukan.';

  @override
  String get errorTradeActivityNotFound => 'Aktivitas trade tidak ditemukan.';

  @override
  String get errorTradeNotTrader => 'Hanya trader yang bisa melihat pelanggan.';

  @override
  String get commentAudienceTitle => 'Siapa yang bisa berkomentar';

  @override
  String get commentAudienceAccountTitle => 'Izinkan komentar dari';

  @override
  String get commentAudienceAccountHint =>
      'Menjadi pilihan awal untuk postingan baru. Postingan yang sudah terbit tidak berubah.';

  @override
  String get commentAudienceSection => 'Komentar';

  @override
  String get commentAudienceEveryone => 'Semua orang';

  @override
  String get commentAudienceFollowing => 'Orang yang saya ikuti';

  @override
  String get commentAudienceFollowers => 'Pengikut saya';

  @override
  String get commentAudienceFollowingAndFollowers => 'Orang yang saya ikuti dan pengikut saya';

  @override
  String get commentAudienceOff => 'Matikan komentar';

  @override
  String get commentAudienceOffHint => 'Komentar lama disembunyikan dan muncul lagi saat komentar dinyalakan.';

  @override
  String get commentAudienceSaved => 'Pengaturan komentar disimpan.';

  @override
  String get commentsTurnOff => 'Matikan komentar';

  @override
  String get commentsTurnOn => 'Nyalakan komentar';

  @override
  String get commentsManage => 'Atur siapa yang bisa berkomentar';

  @override
  String get commentsTurnedOff => 'Komentar dimatikan.';

  @override
  String get commentsTurnedOn => 'Komentar dinyalakan.';

  @override
  String get commentsDisabled => 'Komentar dinonaktifkan';

  @override
  String get commentsDisabledOwner => 'Komentar dinonaktifkan. Nyalakan lagi dari menu postingan.';

  @override
  String commentsOnlyFollowing(String name) {
    return 'Hanya orang yang diikuti $name yang bisa berkomentar';
  }

  @override
  String commentsOnlyFollowers(String name) {
    return 'Hanya pengikut $name yang bisa berkomentar';
  }

  @override
  String commentsOnlyFollowingAndFollowers(String name) {
    return 'Hanya pengikut $name dan orang yang diikutinya yang bisa berkomentar';
  }

  @override
  String get commentsUnavailable => 'Anda tidak bisa berkomentar di postingan ini';

  @override
  String get errorCommentsOff => 'Komentar untuk postingan ini sudah dinonaktifkan.';

  @override
  String get errorShareLinksDisabled => 'Tautan berbagi belum diaktifkan.';

  @override
  String get errorCommentsRestricted => 'Anda tidak termasuk yang boleh berkomentar di postingan ini.';

  @override
  String get errorInvalidCommentAudience => 'Pilihan siapa yang bisa berkomentar tidak valid.';

  @override
  String get commentsAllOffTitle => 'Matikan komentar di semua postingan';

  @override
  String get commentsAllOffHint => 'Berlaku untuk postingan lama dan baru. Komentar lama disembunyikan, tidak dihapus.';

  @override
  String get commentsAllOffNote =>
      'Komentar sedang dimatikan di semua postingan. Saat dinyalakan lagi, setiap postingan kembali ke pengaturannya masing-masing.';

  @override
  String get commentsAllOffSaved => 'Komentar dimatikan di semua postingan.';

  @override
  String get commentsAllOnSaved => 'Komentar dinyalakan lagi. Setiap postingan kembali ke pengaturannya masing-masing.';

  @override
  String get commentsDisabledByAccount =>
      'Komentar dimatikan untuk semua postingan Anda. Nyalakan lagi di pengaturan komunitas.';

  @override
  String get commentAudienceAllOffLabel => 'Dimatikan di pengaturan';

  @override
  String get errorInvalidCommentSetting => 'Pengaturan komentar tidak valid.';

  @override
  String get noticeTitle => 'Informasi';

  @override
  String get noticeUnavailable => 'Informasi ini tidak tersedia lagi.';

  @override
  String get noticeLevelInfo => 'Info';

  @override
  String get noticeLevelWarning => 'Peringatan';

  @override
  String get noticeLevelCritical => 'Penting';

  @override
  String noticeSentAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String notifNamesTwo(String first, String second) {
    return '$first dan $second';
  }

  @override
  String notifNamesMany(String first, String second, int others) {
    return '$first, $second, dan $others lainnya';
  }

  @override
  String notifNamesMore(String first, int others) {
    return '$first dan $others lainnya';
  }

  @override
  String notifLikedPost(String names) {
    return '$names menyukai postingan Anda';
  }

  @override
  String notifLikedComment(String names) {
    return '$names menyukai komentar Anda';
  }

  @override
  String notifCommentedPost(String names) {
    return '$names mengomentari postingan Anda';
  }

  @override
  String notifRepliedComment(String names) {
    return '$names membalas komentar Anda';
  }

  @override
  String notifFollowedYou(String names) {
    return '$names mulai mengikuti Anda';
  }

  @override
  String get dropFilesHere => 'Lepas file di sini untuk dikirim';

  @override
  String get reactionYou => 'Kamu';

  @override
  String reactionYouAndOthers(int count) {
    return 'Kamu dan $count lainnya';
  }

  @override
  String get reactionPick => 'Pilih reaksi';

  @override
  String get reactionsTitle => 'Reaksi';

  @override
  String reactorsAll(int count) {
    return 'Semua ($count)';
  }

  @override
  String get reactorsEmpty => 'Belum ada reaksi';

  @override
  String get reactorsShow => 'Lihat yang memberi reaksi';

  @override
  String get errorPostReactionsUnavailable => 'Reaksi belum tersedia';

  @override
  String notifReactedPost(String names, String emoji) {
    return '$names memberi reaksi $emoji pada postingan Anda';
  }

  @override
  String get infoCardAutoSummary => 'Ringkasan otomatis';

  @override
  String get quoteAction => 'Kutip';

  @override
  String get quoteComposeTitle => 'Kutip post';

  @override
  String get quoteHint => 'Tambahkan pendapat Anda';

  @override
  String get quotedPostUnavailable => 'Postingan ini tidak tersedia.';

  @override
  String get quotedPostLabel => 'Postingan yang dikutip';

  @override
  String get quotesTitle => 'Kutipan';

  @override
  String get quotesEmpty => 'Belum ada yang mengutip postingan ini.';

  @override
  String get quotesLoadMore => 'Muat lagi';

  @override
  String quotesShow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lihat $count kutipan',
      one: 'Lihat 1 kutipan',
    );
    return '$_temp0';
  }

  @override
  String get notifTypeQuote => 'Kutipan';

  @override
  String notifQuotedPost(String names) {
    return '$names mengutip postingan Anda';
  }

  @override
  String get errorQuotedPostNotFound => 'Postingan yang dikutip sudah tidak tersedia.';

  @override
  String get errorQuoteNotAllowed =>
      'Pemilik postingan membatasi siapa yang bisa membalas, jadi postingan ini tidak bisa dikutip.';

  @override
  String get errorQuoteUnsupported => 'Server belum mendukung kutipan post.';

  @override
  String get priceAlertsTitle => 'Alert harga';

  @override
  String get priceAlertSet => 'Pasang alert';

  @override
  String priceAlertFormTitle(String code) {
    return 'Pasang alert $code';
  }

  @override
  String priceAlertEditTitle(String code) {
    return 'Ubah alert $code';
  }

  @override
  String get priceAlertLastPrice => 'Harga terakhir';

  @override
  String get priceAlertClosePrice => 'Harga penutupan';

  @override
  String get priceAlertNoQuote => 'Harga saham ini belum tersedia.';

  @override
  String get priceAlertSuspended => 'Disuspensi';

  @override
  String get priceAlertKindLabel => 'Kondisi';

  @override
  String get priceAlertKindAbove => 'Harga naik ke';

  @override
  String get priceAlertKindBelow => 'Harga turun ke';

  @override
  String get priceAlertKindDayChange => 'Perubahan harian';

  @override
  String get priceAlertKindRefChange => 'Dari harga acuan';

  @override
  String get priceAlertTargetLabel => 'Harga target';

  @override
  String get priceAlertPercentLabel => 'Perubahan (%)';

  @override
  String get priceAlertPercentHint => '0,5 sampai 100';

  @override
  String get priceAlertRefLabel => 'Harga acuan';

  @override
  String get priceAlertRefHint => 'Misalnya harga beli Anda';

  @override
  String get priceAlertDayChangeHint => 'Dibandingkan dengan harga penutupan hari bursa sebelumnya.';

  @override
  String get priceAlertDirectionUp => 'Naik';

  @override
  String get priceAlertDirectionDown => 'Turun';

  @override
  String get priceAlertDirectionBoth => 'Naik atau turun';

  @override
  String get priceAlertExpiryLabel => 'Berlaku selama';

  @override
  String priceAlertExpiryDays(int days) {
    return '$days hari';
  }

  @override
  String get priceAlertNoteLabel => 'Catatan (opsional)';

  @override
  String get priceAlertNoteHint => 'Misalnya: cek laporan keuangan';

  @override
  String priceAlertActiveCount(int active, int max) {
    return '$active dari $max alert aktif';
  }

  @override
  String priceAlertLimitReached(int max) {
    return 'Anda sudah punya $max alert aktif. Hapus alert lain dulu untuk memasang yang baru.';
  }

  @override
  String get priceAlertProblemPercent => 'Isi 0,5 sampai 100, paling banyak satu angka desimal.';

  @override
  String priceAlertProblemNote(int max) {
    return 'Catatan maksimal $max karakter.';
  }

  @override
  String priceAlertCreated(String code) {
    return 'Alert $code dipasang';
  }

  @override
  String get priceAlertUpdated => 'Alert diperbarui';

  @override
  String get priceAlertView => 'Lihat';

  @override
  String get priceAlertDisclaimer =>
      'Alert dikirim lewat notifikasi saat harga memenuhi kondisi. Harga bisa sedikit tertunda, dan alert bukan rekomendasi transaksi.';

  @override
  String get priceAlertsActive => 'Aktif';

  @override
  String get priceAlertsHistory => 'Riwayat';

  @override
  String get priceAlertsEmpty => 'Belum ada alert aktif. Pasang alert dari halaman saham.';

  @override
  String get priceAlertsHistoryEmpty => 'Belum ada riwayat alert.';

  @override
  String get priceAlertsUnavailable => 'Alert harga belum tersedia.';

  @override
  String priceAlertConditionAbove(String price) {
    return 'Harga ≥ $price';
  }

  @override
  String priceAlertConditionBelow(String price) {
    return 'Harga ≤ $price';
  }

  @override
  String priceAlertConditionDayUp(String percent) {
    return 'Naik $percent hari ini';
  }

  @override
  String priceAlertConditionDayDown(String percent) {
    return 'Turun $percent hari ini';
  }

  @override
  String priceAlertConditionDayBoth(String percent) {
    return 'Naik/turun $percent hari ini';
  }

  @override
  String priceAlertConditionRefUp(String percent, String price) {
    return '+$percent dari acuan $price';
  }

  @override
  String priceAlertConditionRefDown(String percent, String price) {
    return '−$percent dari acuan $price';
  }

  @override
  String priceAlertConditionRefBoth(String percent, String price) {
    return '±$percent dari acuan $price';
  }

  @override
  String priceAlertSinceRef(String change) {
    return '$change sejak acuan';
  }

  @override
  String priceAlertNow(String price) {
    return 'Sekarang $price';
  }

  @override
  String priceAlertExpiresOn(String date) {
    return 'Berlaku sampai $date';
  }

  @override
  String priceAlertEndedOn(String date) {
    return 'Berakhir $date';
  }

  @override
  String priceAlertTriggeredAt(String price, String time) {
    return 'Terpicu di $price · $time';
  }

  @override
  String get priceAlertStatusActive => 'Aktif';

  @override
  String get priceAlertStatusTriggered => 'Terpicu';

  @override
  String get priceAlertStatusExpired => 'Kedaluwarsa';

  @override
  String get priceAlertStatusVoid => 'Dibatalkan';

  @override
  String get priceAlertVoidCorporateAction => 'Dibatalkan karena aksi korporasi mengubah harga acuan bursa.';

  @override
  String get priceAlertReactivate => 'Aktifkan lagi';

  @override
  String get priceAlertReactivated => 'Alert aktif lagi';

  @override
  String get priceAlertDeleteConfirm => 'Hapus alert ini?';

  @override
  String get priceAlertDeleted => 'Alert dihapus';

  @override
  String get notifTypePriceAlert => 'Alert harga';

  @override
  String get errorPriceAlertsDisabled => 'Alert harga belum tersedia.';

  @override
  String get errorInvalidPriceAlert => 'Alert tidak valid. Periksa kembali isinya.';

  @override
  String get errorAlertIndexNotAllowed => 'Alert harga hanya untuk saham, bukan indeks.';

  @override
  String get errorAlertStockExcluded => 'Saham ini tidak bisa dipasangi alert.';

  @override
  String get errorInvalidAlertPrice => 'Harga target harus sesuai fraksi harga BEI.';

  @override
  String get errorInvalidAlertPercent => 'Persentase harus 0,5 sampai 100 dengan satu angka desimal.';

  @override
  String get errorAlertRefRequired => 'Harga saham ini belum tersedia. Isi harga acuan sendiri.';

  @override
  String get errorInvalidAlertRef => 'Harga acuan harus sesuai fraksi harga BEI.';

  @override
  String get errorInvalidAlertExpiry => 'Pilih masa berlaku yang tersedia.';

  @override
  String get errorInvalidAlertNote => 'Catatan maksimal 120 karakter.';

  @override
  String get errorAlertAlreadyMet => 'Harga sekarang sudah memenuhi kondisi alert.';

  @override
  String get errorPriceAlertLimit => 'Batas alert aktif Anda sudah tercapai.';

  @override
  String get errorPriceAlertStockLimit => 'Batas alert aktif untuk saham ini sudah tercapai.';

  @override
  String get errorPriceAlertStocksLimit => 'Batas jumlah saham yang bisa dipasangi alert sudah tercapai.';

  @override
  String get errorPriceAlertNotFound => 'Alert tidak ditemukan.';

  @override
  String errorAlertAlreadyMetPrice(String code, String price) {
    return 'Harga $code sekarang $price, kondisi alert sudah terpenuhi.';
  }

  @override
  String errorAlertAlreadyMetMove(String code, String change) {
    return '$code sudah bergerak $change hari ini, kondisi alert sudah terpenuhi.';
  }

  @override
  String get errorRiskOutdated => 'Pernyataan risiko sudah diperbarui. Baca ulang sebelum melanjutkan.';

  @override
  String get errorTermsOutdated => 'Syarat & Ketentuan sudah diperbarui. Baca ulang sebelum melanjutkan.';

  @override
  String get errorCannotSubscribe => 'Anda belum bisa berlangganan trader ini.';

  @override
  String get errorSubscriptionNotFound => 'Langganan tidak ditemukan.';

  @override
  String get errorNotEligible => 'Anda belum memenuhi syarat untuk ini.';

  @override
  String get errorAlreadyApplied => 'Pengajuan atau keikutsertaan Anda masih berjalan.';

  @override
  String get errorConfirmationRequired => 'Perubahan ini perlu dikonfirmasi dulu.';

  @override
  String get errorCommentNotFound => 'Komentar tidak ditemukan.';

  @override
  String notifIdeaResult(String code, String status) {
    return 'Ide $code: $status';
  }

  @override
  String notifIdeaMove(String change) {
    return 'Harga $change dari harga acuan.';
  }

  @override
  String notifIdeaMoveDays(int days, String change) {
    return 'Setelah $days hari bursa, harga $change dari harga acuan.';
  }

  @override
  String get notifAppealSanctionLifted => 'Sanksi Anda telah dicabut.';

  @override
  String get notifAppealContentRestored => 'Konten Anda telah dipulihkan.';

  @override
  String get notifAppealUpheld => 'Keputusan moderasi tetap berlaku.';

  @override
  String get tradeShareCheckOther => 'Syarat lainnya';

  @override
  String get supportKindOther => 'data sensitif';

  @override
  String get errorTooManyLinks => 'Terlalu banyak tautan dalam teks ini.';

  @override
  String errorTooManyLinksMax(int max) {
    return 'Maksimal $max tautan dalam satu teks.';
  }

  @override
  String get errorTooManyMentions => 'Terlalu banyak mention dalam teks ini.';

  @override
  String errorTooManyMentionsMax(int max) {
    return 'Maksimal $max mention dalam satu teks.';
  }

  @override
  String get errorTooManyStockTags => 'Terlalu banyak tag saham dalam teks ini.';

  @override
  String errorTooManyStockTagsMax(int max) {
    return 'Maksimal $max tag saham dalam satu teks.';
  }

  @override
  String get errorSubscriptionLimit => 'Batas langganan trader Anda sudah tercapai.';

  @override
  String errorSubscriptionLimitMax(int max) {
    return 'Maksimal $max langganan trader.';
  }

  @override
  String errorPriceAlertLimitMax(int max) {
    return 'Maksimal $max alert aktif.';
  }

  @override
  String errorPriceAlertStockLimitMax(int max) {
    return 'Maksimal $max alert aktif untuk satu saham.';
  }

  @override
  String errorPriceAlertStocksLimitMax(int max) {
    return 'Alert bisa dipasang di maksimal $max saham.';
  }

  @override
  String errorIdeaLimitMax(int max) {
    return 'Maksimal $max ide aktif.';
  }

  @override
  String errorIdeaFollowLimitMax(int max) {
    return 'Anda bisa mengikuti maksimal $max ide.';
  }

  @override
  String errorPinLimitMax(int max) {
    return 'Maksimal $max chat bisa disematkan. Lepas sematan chat lain terlebih dahulu.';
  }

  @override
  String errorTooManyTargetsMax(int max) {
    return 'Maksimal $max tujuan untuk sekali kirim.';
  }

  @override
  String errorQueryTooShortMin(int min) {
    return 'Ketik minimal $min karakter.';
  }

  @override
  String errorEditWindowExpiredMinutes(int minutes) {
    return 'Hanya bisa diedit dalam $minutes menit setelah dikirim.';
  }

  @override
  String errorEditWindowClosedMinutes(int minutes) {
    return 'Pesan hanya bisa diedit dalam $minutes menit setelah dikirim.';
  }

  @override
  String errorAttachmentTooLargeMax(String size) {
    return 'Lampiran melebihi batas $size untuk chat ini.';
  }

  @override
  String errorAttachmentTooLongMax(int seconds) {
    return 'Durasi video maksimal $seconds detik. Kirim video yang lebih pendek.';
  }

  @override
  String errorIdeaTargetAbove(String price) {
    return 'Untuk ide bullish, target harus di atas harga terakhir ($price).';
  }

  @override
  String errorIdeaTargetBelow(String price) {
    return 'Untuk ide bearish, target harus di bawah harga terakhir ($price).';
  }
}
