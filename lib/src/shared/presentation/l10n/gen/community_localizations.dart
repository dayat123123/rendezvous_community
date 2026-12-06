import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'community_localizations_en.dart';
import 'community_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CommunityLocalizations
/// returned by `CommunityLocalizations.of(context)`.
///
/// Applications need to include `CommunityLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/community_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CommunityLocalizations.localizationsDelegates,
///   supportedLocales: CommunityLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the CommunityLocalizations.supportedLocales
/// property.
abstract class CommunityLocalizations {
  CommunityLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CommunityLocalizations? of(BuildContext context) {
    return Localizations.of<CommunityLocalizations>(context, CommunityLocalizations);
  }

  static const LocalizationsDelegate<CommunityLocalizations> delegate = _CommunityLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('id'), Locale('en')];

  /// No description provided for @disclaimer.
  ///
  /// In id, this message translates to:
  /// **'Konten ini opini pengguna, bukan rekomendasi investasi.'**
  String get disclaimer;

  /// No description provided for @retry.
  ///
  /// In id, this message translates to:
  /// **'Coba lagi'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In id, this message translates to:
  /// **'Simpan'**
  String get save;

  /// No description provided for @close.
  ///
  /// In id, this message translates to:
  /// **'Tutup'**
  String get close;

  /// No description provided for @you.
  ///
  /// In id, this message translates to:
  /// **'Anda'**
  String get you;

  /// No description provided for @edited.
  ///
  /// In id, this message translates to:
  /// **'(diedit)'**
  String get edited;

  /// No description provided for @justNow.
  ///
  /// In id, this message translates to:
  /// **'baru saja'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In id, this message translates to:
  /// **'{count} mnt'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In id, this message translates to:
  /// **'{count} j'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In id, this message translates to:
  /// **'{count} h'**
  String daysAgo(int count);

  /// No description provided for @errorNetwork.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada koneksi. Periksa jaringan Anda.'**
  String get errorNetwork;

  /// No description provided for @errorUnauthenticated.
  ///
  /// In id, this message translates to:
  /// **'Sesi berakhir. Silakan login ulang di {host}.'**
  String errorUnauthenticated(String host);

  /// No description provided for @errorRateLimited.
  ///
  /// In id, this message translates to:
  /// **'Terlalu cepat. Coba lagi sebentar lagi.'**
  String get errorRateLimited;

  /// No description provided for @errorContentBlocked.
  ///
  /// In id, this message translates to:
  /// **'Konten mengandung kata atau frasa yang tidak diizinkan.'**
  String get errorContentBlocked;

  /// No description provided for @errorInvalidInput.
  ///
  /// In id, this message translates to:
  /// **'Data tidak valid.'**
  String get errorInvalidInput;

  /// No description provided for @errorForbidden.
  ///
  /// In id, this message translates to:
  /// **'Anda tidak memiliki akses untuk aksi ini.'**
  String get errorForbidden;

  /// No description provided for @errorNotFound.
  ///
  /// In id, this message translates to:
  /// **'Konten tidak ditemukan atau sudah dihapus.'**
  String get errorNotFound;

  /// No description provided for @errorUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Layanan sedang tidak tersedia. Coba lagi nanti.'**
  String get errorUnavailable;

  /// No description provided for @errorUnknown.
  ///
  /// In id, this message translates to:
  /// **'Terjadi kesalahan. Coba lagi.'**
  String get errorUnknown;

  /// No description provided for @feedLatest.
  ///
  /// In id, this message translates to:
  /// **'Terbaru'**
  String get feedLatest;

  /// No description provided for @feedFollowing.
  ///
  /// In id, this message translates to:
  /// **'Mengikuti'**
  String get feedFollowing;

  /// No description provided for @feedEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada post. Jadilah yang pertama!'**
  String get feedEmpty;

  /// No description provided for @feedFollowingEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada post dari user yang Anda ikuti.'**
  String get feedFollowingEmpty;

  /// No description provided for @stockFeedEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada diskusi tentang \${code}.'**
  String stockFeedEmpty(String code);

  /// No description provided for @userFeedEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada post.'**
  String get userFeedEmpty;

  /// No description provided for @newPosts.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =1{1 post baru} other{{count} post baru}}'**
  String newPosts(int count);

  /// No description provided for @composePrompt.
  ///
  /// In id, this message translates to:
  /// **'Apa pendapat Anda tentang pasar hari ini?'**
  String get composePrompt;

  /// No description provided for @composeTitle.
  ///
  /// In id, this message translates to:
  /// **'Buat post'**
  String get composeTitle;

  /// No description provided for @composeHint.
  ///
  /// In id, this message translates to:
  /// **'Tulis analisis Anda. Gunakan \$KODE untuk menandai saham atau indeks dan @username untuk menyebut user.'**
  String get composeHint;

  /// No description provided for @composeSubmit.
  ///
  /// In id, this message translates to:
  /// **'Kirim'**
  String get composeSubmit;

  /// No description provided for @composeCharsLeft.
  ///
  /// In id, this message translates to:
  /// **'{count} karakter tersisa'**
  String composeCharsLeft(int count);

  /// No description provided for @composeAddImage.
  ///
  /// In id, this message translates to:
  /// **'Tambah gambar'**
  String get composeAddImage;

  /// No description provided for @composeAddImageOrPdf.
  ///
  /// In id, this message translates to:
  /// **'Lampirkan gambar atau PDF'**
  String get composeAddImageOrPdf;

  /// No description provided for @documentTooLarge.
  ///
  /// In id, this message translates to:
  /// **'PDF maksimal 10 MB.'**
  String get documentTooLarge;

  /// No description provided for @documentOpenFailed.
  ///
  /// In id, this message translates to:
  /// **'Dokumen tidak bisa dibuka. Coba lagi.'**
  String get documentOpenFailed;

  /// No description provided for @documentFallbackName.
  ///
  /// In id, this message translates to:
  /// **'Dokumen.pdf'**
  String get documentFallbackName;

  /// No description provided for @openDocument.
  ///
  /// In id, this message translates to:
  /// **'Buka {name}'**
  String openDocument(String name);

  /// No description provided for @errorAttachmentNotAllowed.
  ///
  /// In id, this message translates to:
  /// **'Format lampiran ini tidak diterima di chat ini. Chat CS menerima format sesuai daftar dari server; chat lain hanya gambar.'**
  String get errorAttachmentNotAllowed;

  /// No description provided for @composeRemoveImage.
  ///
  /// In id, this message translates to:
  /// **'Hapus gambar'**
  String get composeRemoveImage;

  /// No description provided for @composeTooManyImages.
  ///
  /// In id, this message translates to:
  /// **'Maksimal 4 gambar'**
  String get composeTooManyImages;

  /// No description provided for @composeImageTooLarge.
  ///
  /// In id, this message translates to:
  /// **'Ukuran gambar maksimal 5 MB'**
  String get composeImageTooLarge;

  /// No description provided for @composePosted.
  ///
  /// In id, this message translates to:
  /// **'Post terkirim'**
  String get composePosted;

  /// No description provided for @sentimentLabel.
  ///
  /// In id, this message translates to:
  /// **'Sentimen'**
  String get sentimentLabel;

  /// No description provided for @sentimentBullish.
  ///
  /// In id, this message translates to:
  /// **'Bullish'**
  String get sentimentBullish;

  /// No description provided for @sentimentBearish.
  ///
  /// In id, this message translates to:
  /// **'Bearish'**
  String get sentimentBearish;

  /// No description provided for @sentimentNeutral.
  ///
  /// In id, this message translates to:
  /// **'Netral'**
  String get sentimentNeutral;

  /// No description provided for @sentimentNone.
  ///
  /// In id, this message translates to:
  /// **'Tanpa'**
  String get sentimentNone;

  /// No description provided for @like.
  ///
  /// In id, this message translates to:
  /// **'Suka'**
  String get like;

  /// No description provided for @unlike.
  ///
  /// In id, this message translates to:
  /// **'Batal suka'**
  String get unlike;

  /// No description provided for @comment.
  ///
  /// In id, this message translates to:
  /// **'Komentar'**
  String get comment;

  /// No description provided for @reply.
  ///
  /// In id, this message translates to:
  /// **'Balas'**
  String get reply;

  /// No description provided for @postDetail.
  ///
  /// In id, this message translates to:
  /// **'Post'**
  String get postDetail;

  /// No description provided for @postNotFound.
  ///
  /// In id, this message translates to:
  /// **'Post tidak ditemukan atau sudah dihapus.'**
  String get postNotFound;

  /// No description provided for @postDeleted.
  ///
  /// In id, this message translates to:
  /// **'Post dihapus'**
  String get postDeleted;

  /// No description provided for @deletePostConfirm.
  ///
  /// In id, this message translates to:
  /// **'Hapus post ini?'**
  String get deletePostConfirm;

  /// No description provided for @deleteCommentConfirm.
  ///
  /// In id, this message translates to:
  /// **'Hapus komentar ini?'**
  String get deleteCommentConfirm;

  /// No description provided for @comments.
  ///
  /// In id, this message translates to:
  /// **'Komentar'**
  String get comments;

  /// No description provided for @noComments.
  ///
  /// In id, this message translates to:
  /// **'Belum ada komentar. Mulai diskusi!'**
  String get noComments;

  /// No description provided for @writeComment.
  ///
  /// In id, this message translates to:
  /// **'Tulis komentar…'**
  String get writeComment;

  /// No description provided for @replyingTo.
  ///
  /// In id, this message translates to:
  /// **'Membalas {name}'**
  String replyingTo(String name);

  /// No description provided for @commentDeleted.
  ///
  /// In id, this message translates to:
  /// **'[komentar dihapus]'**
  String get commentDeleted;

  /// No description provided for @viewMoreReplies.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =1{Lihat 1 balasan lainnya} other{Lihat {count} balasan lainnya}}'**
  String viewMoreReplies(int count);

  /// No description provided for @loadMoreComments.
  ///
  /// In id, this message translates to:
  /// **'Muat komentar lainnya'**
  String get loadMoreComments;

  /// No description provided for @continueThread.
  ///
  /// In id, this message translates to:
  /// **'Lanjutkan thread'**
  String get continueThread;

  /// No description provided for @commentSortTop.
  ///
  /// In id, this message translates to:
  /// **'Disarankan'**
  String get commentSortTop;

  /// No description provided for @commentSortLatest.
  ///
  /// In id, this message translates to:
  /// **'Terbaru'**
  String get commentSortLatest;

  /// No description provided for @commentSortTooltip.
  ///
  /// In id, this message translates to:
  /// **'Urutkan komentar'**
  String get commentSortTooltip;

  /// No description provided for @commentsFirst.
  ///
  /// In id, this message translates to:
  /// **'Jadilah yang pertama berkomentar'**
  String get commentsFirst;

  /// No description provided for @viewMoreComments.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =1{Lihat 1 komentar lainnya} other{Lihat {count} komentar lainnya}}'**
  String viewMoreComments(int count);

  /// No description provided for @addComment.
  ///
  /// In id, this message translates to:
  /// **'Tambahkan komentar…'**
  String get addComment;

  /// No description provided for @threadContext.
  ///
  /// In id, this message translates to:
  /// **'Melanjutkan thread'**
  String get threadContext;

  /// No description provided for @collapse.
  ///
  /// In id, this message translates to:
  /// **'Ciutkan'**
  String get collapse;

  /// No description provided for @expand.
  ///
  /// In id, this message translates to:
  /// **'Bentangkan'**
  String get expand;

  /// No description provided for @hiddenReplies.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =1{1 balasan disembunyikan} other{{count} balasan disembunyikan}}'**
  String hiddenReplies(int count);

  /// No description provided for @newCommentsAvailable.
  ///
  /// In id, this message translates to:
  /// **'Ada komentar baru'**
  String get newCommentsAvailable;

  /// No description provided for @report.
  ///
  /// In id, this message translates to:
  /// **'Laporkan'**
  String get report;

  /// No description provided for @reportTitle.
  ///
  /// In id, this message translates to:
  /// **'Laporkan konten'**
  String get reportTitle;

  /// No description provided for @reportDetailsHint.
  ///
  /// In id, this message translates to:
  /// **'Keterangan tambahan (opsional)'**
  String get reportDetailsHint;

  /// No description provided for @reportSent.
  ///
  /// In id, this message translates to:
  /// **'Laporan terkirim. Terima kasih.'**
  String get reportSent;

  /// No description provided for @reasonSpam.
  ///
  /// In id, this message translates to:
  /// **'Spam'**
  String get reasonSpam;

  /// No description provided for @reasonAbuse.
  ///
  /// In id, this message translates to:
  /// **'Pelecehan / kasar'**
  String get reasonAbuse;

  /// No description provided for @reasonScam.
  ///
  /// In id, this message translates to:
  /// **'Penipuan'**
  String get reasonScam;

  /// No description provided for @reasonPumpAndDump.
  ///
  /// In id, this message translates to:
  /// **'Ajakan goreng saham'**
  String get reasonPumpAndDump;

  /// No description provided for @reasonMisinformation.
  ///
  /// In id, this message translates to:
  /// **'Informasi menyesatkan'**
  String get reasonMisinformation;

  /// No description provided for @reasonOther.
  ///
  /// In id, this message translates to:
  /// **'Lainnya'**
  String get reasonOther;

  /// No description provided for @block.
  ///
  /// In id, this message translates to:
  /// **'Blokir'**
  String get block;

  /// No description provided for @unblock.
  ///
  /// In id, this message translates to:
  /// **'Buka blokir'**
  String get unblock;

  /// No description provided for @blockConfirm.
  ///
  /// In id, this message translates to:
  /// **'Blokir {name}? Anda tidak akan saling melihat post, komentar, dan pesan.'**
  String blockConfirm(String name);

  /// No description provided for @blocked.
  ///
  /// In id, this message translates to:
  /// **'{name} diblokir'**
  String blocked(String name);

  /// No description provided for @unblockConfirm.
  ///
  /// In id, this message translates to:
  /// **'Buka blokir {name}? Anda akan kembali bisa saling melihat post, komentar, dan pesan.'**
  String unblockConfirm(String name);

  /// No description provided for @unblocked.
  ///
  /// In id, this message translates to:
  /// **'{name} tidak lagi diblokir'**
  String unblocked(String name);

  /// No description provided for @blockedUsersTitle.
  ///
  /// In id, this message translates to:
  /// **'Akun yang diblokir'**
  String get blockedUsersTitle;

  /// No description provided for @blockedUsersHint.
  ///
  /// In id, this message translates to:
  /// **'Lihat dan buka blokir akun yang Anda blokir.'**
  String get blockedUsersHint;

  /// No description provided for @blockedUsersEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada akun yang Anda blokir.'**
  String get blockedUsersEmpty;

  /// No description provided for @blockedUsersManage.
  ///
  /// In id, this message translates to:
  /// **'Kelola'**
  String get blockedUsersManage;

  /// No description provided for @follow.
  ///
  /// In id, this message translates to:
  /// **'Ikuti'**
  String get follow;

  /// No description provided for @followingLabel.
  ///
  /// In id, this message translates to:
  /// **'Mengikuti'**
  String get followingLabel;

  /// No description provided for @followers.
  ///
  /// In id, this message translates to:
  /// **'{count} pengikut'**
  String followers(int count);

  /// No description provided for @followingCount.
  ///
  /// In id, this message translates to:
  /// **'{count} mengikuti'**
  String followingCount(int count);

  /// No description provided for @postsCount.
  ///
  /// In id, this message translates to:
  /// **'{count} post'**
  String postsCount(int count);

  /// No description provided for @profileStatPosts.
  ///
  /// In id, this message translates to:
  /// **'Post'**
  String get profileStatPosts;

  /// No description provided for @profileStatFollowers.
  ///
  /// In id, this message translates to:
  /// **'Pengikut'**
  String get profileStatFollowers;

  /// No description provided for @followsYou.
  ///
  /// In id, this message translates to:
  /// **'Mengikuti Anda'**
  String get followsYou;

  /// No description provided for @sendMessage.
  ///
  /// In id, this message translates to:
  /// **'Kirim pesan'**
  String get sendMessage;

  /// No description provided for @editProfile.
  ///
  /// In id, this message translates to:
  /// **'Ubah profil'**
  String get editProfile;

  /// No description provided for @displayName.
  ///
  /// In id, this message translates to:
  /// **'Nama tampilan'**
  String get displayName;

  /// No description provided for @bio.
  ///
  /// In id, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @changeAvatar.
  ///
  /// In id, this message translates to:
  /// **'Ganti foto'**
  String get changeAvatar;

  /// No description provided for @profileNotFound.
  ///
  /// In id, this message translates to:
  /// **'User tidak ditemukan.'**
  String get profileNotFound;

  /// No description provided for @watch.
  ///
  /// In id, this message translates to:
  /// **'Pantau'**
  String get watch;

  /// No description provided for @watching.
  ///
  /// In id, this message translates to:
  /// **'Dipantau'**
  String get watching;

  /// No description provided for @watchers.
  ///
  /// In id, this message translates to:
  /// **'{count} pemantau'**
  String watchers(int count);

  /// No description provided for @stockDiscussion.
  ///
  /// In id, this message translates to:
  /// **'Diskusi'**
  String get stockDiscussion;

  /// No description provided for @stockNotFound.
  ///
  /// In id, this message translates to:
  /// **'Kode saham atau indeks tidak valid.'**
  String get stockNotFound;

  /// No description provided for @chats.
  ///
  /// In id, this message translates to:
  /// **'Chat'**
  String get chats;

  /// No description provided for @noChats.
  ///
  /// In id, this message translates to:
  /// **'Belum ada percakapan.'**
  String get noChats;

  /// No description provided for @selectChat.
  ///
  /// In id, this message translates to:
  /// **'Pilih percakapan untuk mulai chat.'**
  String get selectChat;

  /// No description provided for @newGroup.
  ///
  /// In id, this message translates to:
  /// **'Grup baru'**
  String get newGroup;

  /// No description provided for @groupName.
  ///
  /// In id, this message translates to:
  /// **'Nama grup'**
  String get groupName;

  /// No description provided for @addMembers.
  ///
  /// In id, this message translates to:
  /// **'Tambah anggota'**
  String get addMembers;

  /// No description provided for @create.
  ///
  /// In id, this message translates to:
  /// **'Buat'**
  String get create;

  /// No description provided for @searchUsers.
  ///
  /// In id, this message translates to:
  /// **'Cari user…'**
  String get searchUsers;

  /// No description provided for @members.
  ///
  /// In id, this message translates to:
  /// **'{count} anggota'**
  String members(int count);

  /// No description provided for @online.
  ///
  /// In id, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @typing.
  ///
  /// In id, this message translates to:
  /// **'{name} sedang mengetik…'**
  String typing(String name);

  /// No description provided for @typingMany.
  ///
  /// In id, this message translates to:
  /// **'Beberapa orang sedang mengetik…'**
  String get typingMany;

  /// No description provided for @typingSomeone.
  ///
  /// In id, this message translates to:
  /// **'Seseorang sedang mengetik…'**
  String get typingSomeone;

  /// No description provided for @messageHint.
  ///
  /// In id, this message translates to:
  /// **'Tulis pesan…'**
  String get messageHint;

  /// No description provided for @messageDeleted.
  ///
  /// In id, this message translates to:
  /// **'[pesan dihapus]'**
  String get messageDeleted;

  /// No description provided for @messageFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal terkirim. Ketuk untuk kirim ulang.'**
  String get messageFailed;

  /// No description provided for @messageRead.
  ///
  /// In id, this message translates to:
  /// **'Dibaca'**
  String get messageRead;

  /// No description provided for @messageSent.
  ///
  /// In id, this message translates to:
  /// **'Terkirim'**
  String get messageSent;

  /// No description provided for @messageSending.
  ///
  /// In id, this message translates to:
  /// **'Mengirim…'**
  String get messageSending;

  /// No description provided for @messagePending.
  ///
  /// In id, this message translates to:
  /// **'Menunggu dikirim'**
  String get messagePending;

  /// No description provided for @offlineBanner.
  ///
  /// In id, this message translates to:
  /// **'Anda sedang offline. Menampilkan data tersimpan.'**
  String get offlineBanner;

  /// No description provided for @offlineChatBanner.
  ///
  /// In id, this message translates to:
  /// **'Anda sedang offline. Pesan teks dikirim otomatis saat tersambung kembali.'**
  String get offlineChatBanner;

  /// No description provided for @errorAttachmentOffline.
  ///
  /// In id, this message translates to:
  /// **'Gambar dan dokumen hanya bisa dikirim saat online.'**
  String get errorAttachmentOffline;

  /// No description provided for @reconnecting.
  ///
  /// In id, this message translates to:
  /// **'Menyambungkan ulang…'**
  String get reconnecting;

  /// No description provided for @attachment.
  ///
  /// In id, this message translates to:
  /// **'[lampiran]'**
  String get attachment;

  /// No description provided for @replyToMessage.
  ///
  /// In id, this message translates to:
  /// **'Balas pesan'**
  String get replyToMessage;

  /// No description provided for @deleteMessageConfirm.
  ///
  /// In id, this message translates to:
  /// **'Hapus pesan ini untuk semua orang?'**
  String get deleteMessageConfirm;

  /// No description provided for @leaveRoom.
  ///
  /// In id, this message translates to:
  /// **'Keluar'**
  String get leaveRoom;

  /// No description provided for @mute.
  ///
  /// In id, this message translates to:
  /// **'Bisukan'**
  String get mute;

  /// No description provided for @unmute.
  ///
  /// In id, this message translates to:
  /// **'Aktifkan suara'**
  String get unmute;

  /// No description provided for @sendShortcutHint.
  ///
  /// In id, this message translates to:
  /// **'Enter untuk kirim, Shift+Enter untuk baris baru'**
  String get sendShortcutHint;

  /// No description provided for @notifications.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi'**
  String get notifications;

  /// No description provided for @noNotifications.
  ///
  /// In id, this message translates to:
  /// **'Belum ada notifikasi.'**
  String get noNotifications;

  /// No description provided for @markAllRead.
  ///
  /// In id, this message translates to:
  /// **'Tandai semua dibaca'**
  String get markAllRead;

  /// No description provided for @notifReply.
  ///
  /// In id, this message translates to:
  /// **'{name} membalas Anda'**
  String notifReply(String name);

  /// No description provided for @notifMention.
  ///
  /// In id, this message translates to:
  /// **'{name} menyebut Anda'**
  String notifMention(String name);

  /// No description provided for @notifLike.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =1{{name} menyukai konten Anda} other{{name} dan {others} lainnya menyukai konten Anda}}'**
  String notifLike(String name, int count, int others);

  /// No description provided for @notifFollow.
  ///
  /// In id, this message translates to:
  /// **'{name} mulai mengikuti Anda'**
  String notifFollow(String name);

  /// No description provided for @notifMessage.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =1{Pesan baru dari {name}} other{{count} pesan baru dari {name}}}'**
  String notifMessage(String name, int count);

  /// No description provided for @someone.
  ///
  /// In id, this message translates to:
  /// **'Seseorang'**
  String get someone;

  /// No description provided for @typingShort.
  ///
  /// In id, this message translates to:
  /// **'mengetik…'**
  String get typingShort;

  /// No description provided for @messageDelivered.
  ///
  /// In id, this message translates to:
  /// **'Diterima'**
  String get messageDelivered;

  /// No description provided for @pollAddTooltip.
  ///
  /// In id, this message translates to:
  /// **'Tambah polling'**
  String get pollAddTooltip;

  /// No description provided for @pollRemove.
  ///
  /// In id, this message translates to:
  /// **'Hapus polling'**
  String get pollRemove;

  /// No description provided for @pollOptionHint.
  ///
  /// In id, this message translates to:
  /// **'Pilihan {index}'**
  String pollOptionHint(int index);

  /// No description provided for @pollAddOption.
  ///
  /// In id, this message translates to:
  /// **'Tambah pilihan'**
  String get pollAddOption;

  /// No description provided for @pollDuration.
  ///
  /// In id, this message translates to:
  /// **'Durasi'**
  String get pollDuration;

  /// No description provided for @pollDuration1h.
  ///
  /// In id, this message translates to:
  /// **'1 jam'**
  String get pollDuration1h;

  /// No description provided for @pollDuration6h.
  ///
  /// In id, this message translates to:
  /// **'6 jam'**
  String get pollDuration6h;

  /// No description provided for @pollDuration1d.
  ///
  /// In id, this message translates to:
  /// **'1 hari'**
  String get pollDuration1d;

  /// No description provided for @pollDuration3d.
  ///
  /// In id, this message translates to:
  /// **'3 hari'**
  String get pollDuration3d;

  /// No description provided for @pollDuration7d.
  ///
  /// In id, this message translates to:
  /// **'7 hari'**
  String get pollDuration7d;

  /// No description provided for @pollVotes.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =0{Belum ada suara} other{{count} suara}}'**
  String pollVotes(int count);

  /// No description provided for @pollEndsIn.
  ///
  /// In id, this message translates to:
  /// **'Sisa {time}'**
  String pollEndsIn(String time);

  /// No description provided for @pollEnded.
  ///
  /// In id, this message translates to:
  /// **'Polling selesai'**
  String get pollEnded;

  /// No description provided for @pollYourVote.
  ///
  /// In id, this message translates to:
  /// **'Pilihan Anda'**
  String get pollYourVote;

  /// No description provided for @pollInvalidDraft.
  ///
  /// In id, this message translates to:
  /// **'Isi 2–4 pilihan berbeda, masing-masing maksimal 40 karakter.'**
  String get pollInvalidDraft;

  /// No description provided for @pollTimeMinutes.
  ///
  /// In id, this message translates to:
  /// **'{count} menit'**
  String pollTimeMinutes(int count);

  /// No description provided for @pollTimeHours.
  ///
  /// In id, this message translates to:
  /// **'{count} jam'**
  String pollTimeHours(int count);

  /// No description provided for @pollTimeDays.
  ///
  /// In id, this message translates to:
  /// **'{count} hari'**
  String pollTimeDays(int count);

  /// No description provided for @errorPollClosed.
  ///
  /// In id, this message translates to:
  /// **'Polling sudah berakhir.'**
  String get errorPollClosed;

  /// No description provided for @errorAlreadyVoted.
  ///
  /// In id, this message translates to:
  /// **'Anda sudah memilih di polling ini.'**
  String get errorAlreadyVoted;

  /// No description provided for @errorOwnPoll.
  ///
  /// In id, this message translates to:
  /// **'Anda tidak bisa memilih di polling sendiri.'**
  String get errorOwnPoll;

  /// No description provided for @errorInvalidPoll.
  ///
  /// In id, this message translates to:
  /// **'Polling tidak valid. Periksa pilihan dan durasinya.'**
  String get errorInvalidPoll;

  /// No description provided for @errorDuplicateContent.
  ///
  /// In id, this message translates to:
  /// **'Konten yang sama sudah dikirim berulang kali. Coba lagi beberapa menit lagi.'**
  String get errorDuplicateContent;

  /// No description provided for @errorUserMuted.
  ///
  /// In id, this message translates to:
  /// **'Akun Anda sedang dibatasi dan belum bisa mengirim konten.'**
  String get errorUserMuted;

  /// No description provided for @today.
  ///
  /// In id, this message translates to:
  /// **'Hari ini'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In id, this message translates to:
  /// **'Kemarin'**
  String get yesterday;

  /// No description provided for @supportOfficialBadge.
  ///
  /// In id, this message translates to:
  /// **'CS Resmi'**
  String get supportOfficialBadge;

  /// No description provided for @supportOfficialChannel.
  ///
  /// In id, this message translates to:
  /// **'Layanan resmi'**
  String get supportOfficialChannel;

  /// No description provided for @supportOpenLink.
  ///
  /// In id, this message translates to:
  /// **'Buka panduan'**
  String get supportOpenLink;

  /// No description provided for @supportRatePrompt.
  ///
  /// In id, this message translates to:
  /// **'Beri nilai layanan ini'**
  String get supportRatePrompt;

  /// No description provided for @supportRated.
  ///
  /// In id, this message translates to:
  /// **'Terima kasih atas penilaian Anda'**
  String get supportRated;

  /// No description provided for @errorSecretRequestBlocked.
  ///
  /// In id, this message translates to:
  /// **'Pesan ditahan: CS tidak boleh meminta OTP, PIN, atau password. Supervisor sudah diberi tahu.'**
  String get errorSecretRequestBlocked;

  /// No description provided for @supportTitle.
  ///
  /// In id, this message translates to:
  /// **'Bantuan / Chat CS'**
  String get supportTitle;

  /// No description provided for @supportPickTopic.
  ///
  /// In id, this message translates to:
  /// **'Apa yang bisa kami bantu?'**
  String get supportPickTopic;

  /// No description provided for @supportPickTopicHint.
  ///
  /// In id, this message translates to:
  /// **'Pilih topik agar CS yang tepat langsung membantu Anda.'**
  String get supportPickTopicHint;

  /// No description provided for @supportHistory.
  ///
  /// In id, this message translates to:
  /// **'Lihat riwayat chat'**
  String get supportHistory;

  /// No description provided for @supportOutOfHours.
  ///
  /// In id, this message translates to:
  /// **'CS sedang di luar jam layanan. Pesan Anda dibalas mulai {time}.'**
  String supportOutOfHours(String time);

  /// No description provided for @supportStatusWaiting.
  ///
  /// In id, this message translates to:
  /// **'Menunggu CS'**
  String get supportStatusWaiting;

  /// No description provided for @supportQueueAhead.
  ///
  /// In id, this message translates to:
  /// **'{count} tiket di depan Anda'**
  String supportQueueAhead(int count);

  /// No description provided for @supportStatusHandled.
  ///
  /// In id, this message translates to:
  /// **'Ditangani oleh {name} – CS Resmi'**
  String supportStatusHandled(String name);

  /// No description provided for @supportStatusWaitingYou.
  ///
  /// In id, this message translates to:
  /// **'Menunggu balasan Anda'**
  String get supportStatusWaitingYou;

  /// No description provided for @supportStatusResolved.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get supportStatusResolved;

  /// No description provided for @supportStatusClosed.
  ///
  /// In id, this message translates to:
  /// **'Ditutup'**
  String get supportStatusClosed;

  /// No description provided for @supportMenu.
  ///
  /// In id, this message translates to:
  /// **'Menu bantuan'**
  String get supportMenu;

  /// No description provided for @supportEndChat.
  ///
  /// In id, this message translates to:
  /// **'Akhiri chat'**
  String get supportEndChat;

  /// No description provided for @supportEndConfirm.
  ///
  /// In id, this message translates to:
  /// **'Akhiri chat dan tandai tiket ini selesai?'**
  String get supportEndConfirm;

  /// No description provided for @supportComplaint.
  ///
  /// In id, this message translates to:
  /// **'Ajukan pengaduan'**
  String get supportComplaint;

  /// No description provided for @supportComplaintConfirm.
  ///
  /// In id, this message translates to:
  /// **'Tiket ini akan dicatat sebagai pengaduan resmi dengan tenggat penyelesaian. Lanjutkan?'**
  String get supportComplaintConfirm;

  /// No description provided for @supportReportFake.
  ///
  /// In id, this message translates to:
  /// **'Laporkan CS palsu'**
  String get supportReportFake;

  /// No description provided for @supportReportFakeHint.
  ///
  /// In id, this message translates to:
  /// **'Ceritakan kejadiannya: siapa yang menghubungi, lewat apa, dan apa yang diminta.'**
  String get supportReportFakeHint;

  /// No description provided for @supportSend.
  ///
  /// In id, this message translates to:
  /// **'Kirim'**
  String get supportSend;

  /// No description provided for @supportMyTickets.
  ///
  /// In id, this message translates to:
  /// **'Tiket saya'**
  String get supportMyTickets;

  /// No description provided for @supportNoTickets.
  ///
  /// In id, this message translates to:
  /// **'Belum ada tiket.'**
  String get supportNoTickets;

  /// No description provided for @supportNewTicket.
  ///
  /// In id, this message translates to:
  /// **'Buat tiket baru'**
  String get supportNewTicket;

  /// No description provided for @supportRateTitle.
  ///
  /// In id, this message translates to:
  /// **'Nilai layanan CS'**
  String get supportRateTitle;

  /// No description provided for @supportRateComment.
  ///
  /// In id, this message translates to:
  /// **'Komentar (opsional)'**
  String get supportRateComment;

  /// No description provided for @supportRateSubmit.
  ///
  /// In id, this message translates to:
  /// **'Kirim nilai'**
  String get supportRateSubmit;

  /// No description provided for @supportSensitiveWarning.
  ///
  /// In id, this message translates to:
  /// **'Pesan ini berisi {kinds} dan akan disamarkan. CS {host} tidak pernah meminta OTP, PIN, atau password.'**
  String supportSensitiveWarning(String kinds, String host);

  /// No description provided for @supportKindOtp.
  ///
  /// In id, this message translates to:
  /// **'kode OTP'**
  String get supportKindOtp;

  /// No description provided for @supportKindPassword.
  ///
  /// In id, this message translates to:
  /// **'password/PIN'**
  String get supportKindPassword;

  /// No description provided for @supportKindCard.
  ///
  /// In id, this message translates to:
  /// **'nomor kartu'**
  String get supportKindCard;

  /// No description provided for @supportKindNik.
  ///
  /// In id, this message translates to:
  /// **'NIK'**
  String get supportKindNik;

  /// No description provided for @supportKindAccount.
  ///
  /// In id, this message translates to:
  /// **'nomor rekening'**
  String get supportKindAccount;

  /// No description provided for @supportComplaintFiled.
  ///
  /// In id, this message translates to:
  /// **'Pengaduan dicatat. Tenggat penyelesaian tampil di chat.'**
  String get supportComplaintFiled;

  /// No description provided for @supportFakeReported.
  ///
  /// In id, this message translates to:
  /// **'Laporan terkirim. Tim kami segera menindaklanjuti.'**
  String get supportFakeReported;

  /// No description provided for @supportClosed.
  ///
  /// In id, this message translates to:
  /// **'Chat diakhiri.'**
  String get supportClosed;

  /// No description provided for @officialAccountBadge.
  ///
  /// In id, this message translates to:
  /// **'Resmi'**
  String get officialAccountBadge;

  /// No description provided for @pinnedLabel.
  ///
  /// In id, this message translates to:
  /// **'Disematkan'**
  String get pinnedLabel;

  /// No description provided for @announcementLabel.
  ///
  /// In id, this message translates to:
  /// **'Pengumuman'**
  String get announcementLabel;

  /// No description provided for @notifAnnouncement.
  ///
  /// In id, this message translates to:
  /// **'{name} membuat pengumuman'**
  String notifAnnouncement(String name);

  /// No description provided for @supportTicketClosedNotice.
  ///
  /// In id, this message translates to:
  /// **'Tiket #{ticket} sudah ditutup dan tidak bisa dibalas lagi.'**
  String supportTicketClosedNotice(String ticket);

  /// No description provided for @supportTicketMeta.
  ///
  /// In id, this message translates to:
  /// **'{date} · {status}'**
  String supportTicketMeta(String date, String status);

  /// No description provided for @supportRating.
  ///
  /// In id, this message translates to:
  /// **'Nilai {rating}/5'**
  String supportRating(int rating);

  /// No description provided for @supportUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Chat CS belum tersedia. Coba lagi sebentar lagi.'**
  String get supportUnavailable;

  /// No description provided for @errorUnsupportedType.
  ///
  /// In id, this message translates to:
  /// **'Jenis file tidak didukung. Gambar: JPEG, PNG, WebP, atau GIF (foto profil tanpa GIF). Chat CS juga menerima dokumen dan video sesuai daftar format dari server.'**
  String get errorUnsupportedType;

  /// No description provided for @errorFileTooLarge.
  ///
  /// In id, this message translates to:
  /// **'File terlalu besar. Batasnya 5 MB untuk gambar dan 2 MB untuk foto profil; batas dokumen dan video di chat CS diatur server.'**
  String get errorFileTooLarge;

  /// No description provided for @errorEmptyFile.
  ///
  /// In id, this message translates to:
  /// **'File kosong. Pilih file lain.'**
  String get errorEmptyFile;

  /// No description provided for @errorInvalidImage.
  ///
  /// In id, this message translates to:
  /// **'Gambar rusak atau tidak bisa dibaca. Coba gambar lain.'**
  String get errorInvalidImage;

  /// No description provided for @errorImageTooLarge.
  ///
  /// In id, this message translates to:
  /// **'Resolusi gambar terlalu besar. Maksimal 10.000 piksel per sisi dan 40 megapiksel.'**
  String get errorImageTooLarge;

  /// No description provided for @errorInvalidPdf.
  ///
  /// In id, this message translates to:
  /// **'PDF rusak atau tidak bisa dibaca.'**
  String get errorInvalidPdf;

  /// No description provided for @errorPdfEncrypted.
  ///
  /// In id, this message translates to:
  /// **'PDF yang dikunci kata sandi tidak bisa dikirim. Buka kuncinya dulu, lalu kirim ulang.'**
  String get errorPdfEncrypted;

  /// No description provided for @errorPdfActiveContent.
  ///
  /// In id, this message translates to:
  /// **'PDF berisi skrip, file tersemat, atau konten aktif lain. Simpan ulang sebagai PDF biasa (misalnya lewat Cetak ke PDF), lalu kirim ulang.'**
  String get errorPdfActiveContent;

  /// No description provided for @errorUploadForbidden.
  ///
  /// In id, this message translates to:
  /// **'Anda tidak diizinkan mengunggah file ke sini.'**
  String get errorUploadForbidden;

  /// No description provided for @errorTooManyUploads.
  ///
  /// In id, this message translates to:
  /// **'Batas unggahan hari ini sudah tercapai. Coba lagi besok.'**
  String get errorTooManyUploads;

  /// No description provided for @errorUploadBusy.
  ///
  /// In id, this message translates to:
  /// **'Server unggahan sedang sibuk. Coba lagi sebentar lagi.'**
  String get errorUploadBusy;

  /// No description provided for @errorStorageUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Unggahan file sedang tidak tersedia. Coba lagi nanti.'**
  String get errorStorageUnavailable;

  /// No description provided for @errorConsentRequired.
  ///
  /// In id, this message translates to:
  /// **'Setujui Syarat & Ketentuan dan Pedoman Komunitas terbaru untuk mengirim konten.'**
  String get errorConsentRequired;

  /// No description provided for @consentDeclined.
  ///
  /// In id, this message translates to:
  /// **'Belum terkirim. Setujui dokumen terbaru untuk mengirim; tulisan Anda tetap tersimpan.'**
  String get consentDeclined;

  /// No description provided for @consentTitle.
  ///
  /// In id, this message translates to:
  /// **'Persetujuan diperlukan'**
  String get consentTitle;

  /// No description provided for @consentIntro.
  ///
  /// In id, this message translates to:
  /// **'Sebelum ikut berdiskusi, baca dan setujui dokumen berikut.'**
  String get consentIntro;

  /// No description provided for @consentAgree.
  ///
  /// In id, this message translates to:
  /// **'Saya telah membaca dan menyetujui {documents}.'**
  String consentAgree(String documents);

  /// No description provided for @consentAccept.
  ///
  /// In id, this message translates to:
  /// **'Setuju'**
  String get consentAccept;

  /// No description provided for @consentLater.
  ///
  /// In id, this message translates to:
  /// **'Nanti'**
  String get consentLater;

  /// No description provided for @consentRead.
  ///
  /// In id, this message translates to:
  /// **'Baca'**
  String get consentRead;

  /// No description provided for @consentReview.
  ///
  /// In id, this message translates to:
  /// **'Tinjau'**
  String get consentReview;

  /// No description provided for @consentAccepted.
  ///
  /// In id, this message translates to:
  /// **'Terima kasih. Persetujuan Anda sudah tersimpan.'**
  String get consentAccepted;

  /// No description provided for @consentBannerUpdated.
  ///
  /// In id, this message translates to:
  /// **'{documents} diperbarui — tinjau dan setujui.'**
  String consentBannerUpdated(String documents);

  /// No description provided for @consentBannerRequired.
  ///
  /// In id, this message translates to:
  /// **'Tinjau dan setujui {documents} untuk ikut berdiskusi.'**
  String consentBannerRequired(String documents);

  /// No description provided for @legalVersion.
  ///
  /// In id, this message translates to:
  /// **'Versi {version} · berlaku {date}'**
  String legalVersion(int version, String date);

  /// No description provided for @legalChanges.
  ///
  /// In id, this message translates to:
  /// **'Yang berubah'**
  String get legalChanges;

  /// No description provided for @listAnd.
  ///
  /// In id, this message translates to:
  /// **'dan'**
  String get listAnd;

  /// No description provided for @accountSettingsTitle.
  ///
  /// In id, this message translates to:
  /// **'Privasi & akun'**
  String get accountSettingsTitle;

  /// No description provided for @accountLegalSection.
  ///
  /// In id, this message translates to:
  /// **'Dokumen hukum'**
  String get accountLegalSection;

  /// No description provided for @accountDataSection.
  ///
  /// In id, this message translates to:
  /// **'Data Anda'**
  String get accountDataSection;

  /// No description provided for @accountExport.
  ///
  /// In id, this message translates to:
  /// **'Unduh data saya'**
  String get accountExport;

  /// No description provided for @accountExportHint.
  ///
  /// In id, this message translates to:
  /// **'Salinan data komunitas Anda dalam format JSON. Bisa diunduh 3 kali sehari.'**
  String get accountExportHint;

  /// No description provided for @accountExportSaved.
  ///
  /// In id, this message translates to:
  /// **'Data komunitas Anda sudah diunduh.'**
  String get accountExportSaved;

  /// No description provided for @accountExportLimit.
  ///
  /// In id, this message translates to:
  /// **'Unduh data dibatasi 3 kali sehari. Coba lagi besok.'**
  String get accountExportLimit;

  /// No description provided for @accountExportPending.
  ///
  /// In id, this message translates to:
  /// **'Data Anda sedang disiapkan. Kami akan mengirim notifikasi saat siap, lalu ketuk Unduh data saya lagi.'**
  String get accountExportPending;

  /// No description provided for @accountDelete.
  ///
  /// In id, this message translates to:
  /// **'Hapus akun komunitas'**
  String get accountDelete;

  /// No description provided for @accountDeleteHint.
  ///
  /// In id, this message translates to:
  /// **'Menghapus profil dan konten komunitas Anda. Akun trading tidak terpengaruh.'**
  String get accountDeleteHint;

  /// No description provided for @accountDeleteTitle.
  ///
  /// In id, this message translates to:
  /// **'Hapus akun komunitas?'**
  String get accountDeleteTitle;

  /// No description provided for @accountDeleteIntro.
  ///
  /// In id, this message translates to:
  /// **'Yang terjadi bila akun komunitas dihapus:'**
  String get accountDeleteIntro;

  /// No description provided for @accountDeleteContent.
  ///
  /// In id, this message translates to:
  /// **'Postingan, komentar, dan pesan chat Anda dihapus dari tampilan semua orang.'**
  String get accountDeleteContent;

  /// No description provided for @accountDeleteArchive.
  ///
  /// In id, this message translates to:
  /// **'Salinan konten tetap diarsipkan untuk regulator sesuai ketentuan hukum.'**
  String get accountDeleteArchive;

  /// No description provided for @accountDeleteRelations.
  ///
  /// In id, this message translates to:
  /// **'Pengikut, akun yang Anda ikuti, blokir, dan bisukan dihapus.'**
  String get accountDeleteRelations;

  /// No description provided for @accountDeleteSupport.
  ///
  /// In id, this message translates to:
  /// **'Tiket layanan CS tetap tercatat untuk keperluan kepatuhan, tetapi pesan dan lampiran chat CS ikut dihapus.'**
  String get accountDeleteSupport;

  /// No description provided for @accountDeleteTrading.
  ///
  /// In id, this message translates to:
  /// **'Akun trading {host} Anda tidak terpengaruh.'**
  String accountDeleteTrading(String host);

  /// No description provided for @accountDeleteFresh.
  ///
  /// In id, this message translates to:
  /// **'Saat membuka komunitas lagi, profil komunitas baru yang kosong akan dibuat.'**
  String get accountDeleteFresh;

  /// No description provided for @accountDeleteRejoin.
  ///
  /// In id, this message translates to:
  /// **'Setelah dihapus, Anda baru bisa membuka komunitas lagi setelah {time}.'**
  String accountDeleteRejoin(String time);

  /// No description provided for @errorUserBanned.
  ///
  /// In id, this message translates to:
  /// **'Akun Anda diblokir dari fitur komunitas.'**
  String get errorUserBanned;

  /// No description provided for @errorRejoinCooldownIn.
  ///
  /// In id, this message translates to:
  /// **'Akun komunitas Anda baru saja dihapus. Anda bisa bergabung lagi dalam {time}.'**
  String errorRejoinCooldownIn(String time);

  /// No description provided for @errorRejoinCooldown.
  ///
  /// In id, this message translates to:
  /// **'Akun komunitas Anda baru saja dihapus. Silakan coba lagi nanti.'**
  String get errorRejoinCooldown;

  /// No description provided for @accountDeleteTypeToConfirm.
  ///
  /// In id, this message translates to:
  /// **'Ketik {word} untuk konfirmasi'**
  String accountDeleteTypeToConfirm(String word);

  /// No description provided for @accountDeleteWord.
  ///
  /// In id, this message translates to:
  /// **'HAPUS'**
  String get accountDeleteWord;

  /// No description provided for @accountDeleteConfirm.
  ///
  /// In id, this message translates to:
  /// **'Hapus akun'**
  String get accountDeleteConfirm;

  /// No description provided for @accountDeleteProgress.
  ///
  /// In id, this message translates to:
  /// **'Menghapus akun komunitas…'**
  String get accountDeleteProgress;

  /// No description provided for @accountDeleted.
  ///
  /// In id, this message translates to:
  /// **'Akun komunitas Anda sudah dihapus.'**
  String get accountDeleted;

  /// No description provided for @deletedAccount.
  ///
  /// In id, this message translates to:
  /// **'Akun terhapus'**
  String get deletedAccount;

  /// No description provided for @deletedAccountSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Akun ini sudah dihapus'**
  String get deletedAccountSubtitle;

  /// No description provided for @deletedAccountNotice.
  ///
  /// In id, this message translates to:
  /// **'Pengguna ini sudah menghapus akunnya. Riwayat chat tetap bisa dibaca.'**
  String get deletedAccountNotice;

  /// No description provided for @errorNewAccountImage.
  ///
  /// In id, this message translates to:
  /// **'Akun baru belum bisa melampirkan gambar. Coba lagi beberapa hari lagi.'**
  String get errorNewAccountImage;

  /// No description provided for @errorNewAccountLink.
  ///
  /// In id, this message translates to:
  /// **'Akun baru belum bisa membagikan tautan. Coba lagi beberapa hari lagi.'**
  String get errorNewAccountLink;

  /// No description provided for @errorLinkBlocked.
  ///
  /// In id, this message translates to:
  /// **'Tautan ini tidak diizinkan.'**
  String get errorLinkBlocked;

  /// No description provided for @errorContactBlocked.
  ///
  /// In id, this message translates to:
  /// **'Konten ini tidak bisa dikirim karena melanggar Pedoman Komunitas.'**
  String get errorContactBlocked;

  /// No description provided for @errorSlowMode.
  ///
  /// In id, this message translates to:
  /// **'Slow mode aktif. Tunggu {seconds} detik sebelum mengirim lagi.'**
  String errorSlowMode(int seconds);

  /// No description provided for @errorSlowModeShort.
  ///
  /// In id, this message translates to:
  /// **'Slow mode aktif. Tunggu sebentar sebelum mengirim lagi.'**
  String get errorSlowModeShort;

  /// No description provided for @errorDmNotAllowed.
  ///
  /// In id, this message translates to:
  /// **'Pengguna ini tidak menerima pesan langsung dari Anda.'**
  String get errorDmNotAllowed;

  /// No description provided for @errorDmRequestLimit.
  ///
  /// In id, this message translates to:
  /// **'Tunggu sampai penerima menerima permintaan pesan Anda sebelum mengirim pesan lagi.'**
  String get errorDmRequestLimit;

  /// No description provided for @errorOfficialNoDm.
  ///
  /// In id, this message translates to:
  /// **'Akun resmi tidak menerima pesan langsung. Hubungi CS untuk bantuan.'**
  String get errorOfficialNoDm;

  /// No description provided for @officialDmNotice.
  ///
  /// In id, this message translates to:
  /// **'Akun resmi tidak menerima pesan. Hubungi CS untuk bantuan.'**
  String get officialDmNotice;

  /// No description provided for @officialContact.
  ///
  /// In id, this message translates to:
  /// **'Hubungi CS'**
  String get officialContact;

  /// No description provided for @errorSocialDisabled.
  ///
  /// In id, this message translates to:
  /// **'Fitur komunitas sementara tidak tersedia. Chat CS tetap bisa dipakai.'**
  String get errorSocialDisabled;

  /// No description provided for @errorEditWindowExpired.
  ///
  /// In id, this message translates to:
  /// **'Batas waktu edit sudah lewat.'**
  String get errorEditWindowExpired;

  /// No description provided for @errorPollNotEditable.
  ///
  /// In id, this message translates to:
  /// **'Post dengan polling tidak bisa diedit.'**
  String get errorPollNotEditable;

  /// No description provided for @errorImageBlocked.
  ///
  /// In id, this message translates to:
  /// **'Gambar ini tidak bisa diunggah karena melanggar Pedoman Komunitas.'**
  String get errorImageBlocked;

  /// No description provided for @errorImageCheckUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Pemeriksaan gambar sedang tidak tersedia. Coba lagi sebentar lagi.'**
  String get errorImageCheckUnavailable;

  /// No description provided for @errorAppealExists.
  ///
  /// In id, this message translates to:
  /// **'Banding untuk ini sudah pernah diajukan.'**
  String get errorAppealExists;

  /// No description provided for @errorAppealWindowClosed.
  ///
  /// In id, this message translates to:
  /// **'Batas waktu pengajuan banding sudah lewat.'**
  String get errorAppealWindowClosed;

  /// No description provided for @errorAppealNotAllowed.
  ///
  /// In id, this message translates to:
  /// **'Keputusan ini tidak bisa diajukan banding.'**
  String get errorAppealNotAllowed;

  /// No description provided for @errorAppealReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan banding 10–1000 karakter.'**
  String get errorAppealReason;

  /// No description provided for @errorQueryTooShort.
  ///
  /// In id, this message translates to:
  /// **'Kata kunci terlalu pendek.'**
  String get errorQueryTooShort;

  /// No description provided for @errorQueryTooLong.
  ///
  /// In id, this message translates to:
  /// **'Kata kunci terlalu panjang.'**
  String get errorQueryTooLong;

  /// No description provided for @errorShareNotAllowed.
  ///
  /// In id, this message translates to:
  /// **'Post tidak bisa dibagikan ke chat ini.'**
  String get errorShareNotAllowed;

  /// No description provided for @errorTooManyTargets.
  ///
  /// In id, this message translates to:
  /// **'Terlalu banyak tujuan untuk sekali kirim.'**
  String get errorTooManyTargets;

  /// No description provided for @errorDuplicateTarget.
  ///
  /// In id, this message translates to:
  /// **'Tujuan ini sudah ada di daftar kirim.'**
  String get errorDuplicateTarget;

  /// No description provided for @errorBlockedTarget.
  ///
  /// In id, this message translates to:
  /// **'Tidak bisa mengirim ke akun ini.'**
  String get errorBlockedTarget;

  /// No description provided for @errorNotMember.
  ///
  /// In id, this message translates to:
  /// **'Anda bukan anggota chat ini.'**
  String get errorNotMember;

  /// No description provided for @errorUserNotFound.
  ///
  /// In id, this message translates to:
  /// **'Pengguna tidak ditemukan.'**
  String get errorUserNotFound;

  /// No description provided for @errorInvalidTarget.
  ///
  /// In id, this message translates to:
  /// **'Tujuan kirim tidak valid.'**
  String get errorInvalidTarget;

  /// No description provided for @shareReasonDmNotAllowed.
  ///
  /// In id, this message translates to:
  /// **'Tidak menerima pesan'**
  String get shareReasonDmNotAllowed;

  /// No description provided for @shareReasonCannotSend.
  ///
  /// In id, this message translates to:
  /// **'Tidak bisa dikirimi'**
  String get shareReasonCannotSend;

  /// No description provided for @shareReasonAdminsOnly.
  ///
  /// In id, this message translates to:
  /// **'Hanya admin yang bisa mengirim'**
  String get shareReasonAdminsOnly;

  /// No description provided for @shareReasonRoomDisabled.
  ///
  /// In id, this message translates to:
  /// **'Room sedang ditutup'**
  String get shareReasonRoomDisabled;

  /// No description provided for @shareReasonMessageRequest.
  ///
  /// In id, this message translates to:
  /// **'Dikirim sebagai permintaan pesan'**
  String get shareReasonMessageRequest;

  /// No description provided for @errorRequestNotFound.
  ///
  /// In id, this message translates to:
  /// **'Permintaan pesan sudah tidak ada.'**
  String get errorRequestNotFound;

  /// No description provided for @errorInvalidQuietHours.
  ///
  /// In id, this message translates to:
  /// **'Jam tenang tidak valid.'**
  String get errorInvalidQuietHours;

  /// No description provided for @socialUnavailableTitle.
  ///
  /// In id, this message translates to:
  /// **'Komunitas sedang tidak tersedia'**
  String get socialUnavailableTitle;

  /// No description provided for @socialUnavailableBody.
  ///
  /// In id, this message translates to:
  /// **'Fitur komunitas sedang dalam pemeliharaan. Chat CS tetap bisa dipakai.'**
  String get socialUnavailableBody;

  /// No description provided for @featureUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Fitur ini sedang tidak tersedia.'**
  String get featureUnavailable;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In id, this message translates to:
  /// **'Perbarui aplikasi'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredBody.
  ///
  /// In id, this message translates to:
  /// **'Versi aplikasi ini tidak lagi didukung fitur komunitas. Perbarui aplikasi untuk melanjutkan.'**
  String get updateRequiredBody;

  /// No description provided for @moderationHeld.
  ///
  /// In id, this message translates to:
  /// **'Menunggu tinjauan'**
  String get moderationHeld;

  /// No description provided for @moderationHeldHint.
  ///
  /// In id, this message translates to:
  /// **'Hanya Anda yang bisa melihatnya sampai ditinjau moderator.'**
  String get moderationHeldHint;

  /// No description provided for @moderationHidden.
  ///
  /// In id, this message translates to:
  /// **'Disembunyikan moderator'**
  String get moderationHidden;

  /// No description provided for @moderationHiddenHint.
  ///
  /// In id, this message translates to:
  /// **'Konten ini tidak terlihat oleh orang lain.'**
  String get moderationHiddenHint;

  /// No description provided for @messageRequests.
  ///
  /// In id, this message translates to:
  /// **'Permintaan pesan'**
  String get messageRequests;

  /// No description provided for @messageRequestsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada permintaan pesan.'**
  String get messageRequestsEmpty;

  /// No description provided for @messageRequestMessages.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =1{1 pesan} other{{count} pesan}}'**
  String messageRequestMessages(int count);

  /// No description provided for @messageRequestIntro.
  ///
  /// In id, this message translates to:
  /// **'{name} belum Anda ikuti. Terima untuk membalas, atau tolak untuk menyembunyikan permintaan ini.'**
  String messageRequestIntro(String name);

  /// No description provided for @messageRequestAccept.
  ///
  /// In id, this message translates to:
  /// **'Terima'**
  String get messageRequestAccept;

  /// No description provided for @messageRequestDecline.
  ///
  /// In id, this message translates to:
  /// **'Tolak'**
  String get messageRequestDecline;

  /// No description provided for @messageRequestBlock.
  ///
  /// In id, this message translates to:
  /// **'Blokir & laporkan'**
  String get messageRequestBlock;

  /// No description provided for @messageRequestBlockConfirm.
  ///
  /// In id, this message translates to:
  /// **'Blokir {name} dan laporkan permintaan ini sebagai spam?'**
  String messageRequestBlockConfirm(String name);

  /// No description provided for @messageRequestAccepted.
  ///
  /// In id, this message translates to:
  /// **'Permintaan diterima.'**
  String get messageRequestAccepted;

  /// No description provided for @messageRequestDeclined.
  ///
  /// In id, this message translates to:
  /// **'Permintaan ditolak.'**
  String get messageRequestDeclined;

  /// No description provided for @messageRequestImageHidden.
  ///
  /// In id, this message translates to:
  /// **'Gambar diburamkan sampai Anda menerima permintaan.'**
  String get messageRequestImageHidden;

  /// No description provided for @dmRequestSenderNotice.
  ///
  /// In id, this message translates to:
  /// **'Bila {name} belum mengikuti Anda, pesan Anda masuk sebagai permintaan pesan. Anda bisa mengirim hingga {max} pesan sampai permintaan diterima.'**
  String dmRequestSenderNotice(String name, int max);

  /// No description provided for @dmRequestLimitNotice.
  ///
  /// In id, this message translates to:
  /// **'Anda sudah mengirim {max} pesan. Tunggu {name} menerima permintaan pesan Anda.'**
  String dmRequestLimitNotice(String name, int max);

  /// No description provided for @accountMessagesSection.
  ///
  /// In id, this message translates to:
  /// **'Pesan langsung'**
  String get accountMessagesSection;

  /// No description provided for @dmPolicyTitle.
  ///
  /// In id, this message translates to:
  /// **'Siapa yang bisa mengirim pesan langsung'**
  String get dmPolicyTitle;

  /// No description provided for @dmPolicyEveryone.
  ///
  /// In id, this message translates to:
  /// **'Semua orang'**
  String get dmPolicyEveryone;

  /// No description provided for @dmPolicyEveryoneHint.
  ///
  /// In id, this message translates to:
  /// **'Orang yang tidak Anda ikuti masuk ke Permintaan pesan.'**
  String get dmPolicyEveryoneHint;

  /// No description provided for @dmPolicyFollowing.
  ///
  /// In id, this message translates to:
  /// **'Hanya yang saya ikuti'**
  String get dmPolicyFollowing;

  /// No description provided for @dmPolicyNone.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada'**
  String get dmPolicyNone;

  /// No description provided for @dmPolicyNoneHint.
  ///
  /// In id, this message translates to:
  /// **'Percakapan yang sudah ada tetap berjalan.'**
  String get dmPolicyNoneHint;

  /// No description provided for @dmPolicySaved.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan pesan disimpan.'**
  String get dmPolicySaved;

  /// No description provided for @mentionPolicySection.
  ///
  /// In id, this message translates to:
  /// **'Mention'**
  String get mentionPolicySection;

  /// No description provided for @mentionPolicyTitle.
  ///
  /// In id, this message translates to:
  /// **'Siapa yang bisa menyebut saya'**
  String get mentionPolicyTitle;

  /// No description provided for @mentionPolicyHint.
  ///
  /// In id, this message translates to:
  /// **'Orang lain tetap bisa menulis @nama Anda, tetapi bila tidak diizinkan Anda tidak diberi tahu dan nama Anda tidak muncul di saran.'**
  String get mentionPolicyHint;

  /// No description provided for @mentionPolicyEveryone.
  ///
  /// In id, this message translates to:
  /// **'Semua orang'**
  String get mentionPolicyEveryone;

  /// No description provided for @mentionPolicyFollowing.
  ///
  /// In id, this message translates to:
  /// **'Hanya yang saya ikuti'**
  String get mentionPolicyFollowing;

  /// No description provided for @mentionPolicyNone.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada'**
  String get mentionPolicyNone;

  /// No description provided for @mentionPolicySaved.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan mention disimpan.'**
  String get mentionPolicySaved;

  /// No description provided for @appealAction.
  ///
  /// In id, this message translates to:
  /// **'Ajukan banding'**
  String get appealAction;

  /// No description provided for @appealTitle.
  ///
  /// In id, this message translates to:
  /// **'Ajukan banding'**
  String get appealTitle;

  /// No description provided for @appealHint.
  ///
  /// In id, this message translates to:
  /// **'Jelaskan mengapa menurut Anda keputusan ini keliru (10–1000 karakter).'**
  String get appealHint;

  /// No description provided for @appealSubmit.
  ///
  /// In id, this message translates to:
  /// **'Kirim banding'**
  String get appealSubmit;

  /// No description provided for @appealSent.
  ///
  /// In id, this message translates to:
  /// **'Banding terkirim. Kami akan memberi tahu hasilnya.'**
  String get appealSent;

  /// No description provided for @myAppeals.
  ///
  /// In id, this message translates to:
  /// **'Banding saya'**
  String get myAppeals;

  /// No description provided for @myAppealsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada banding.'**
  String get myAppealsEmpty;

  /// No description provided for @appealStatusPending.
  ///
  /// In id, this message translates to:
  /// **'Sedang ditinjau'**
  String get appealStatusPending;

  /// No description provided for @appealStatusAccepted.
  ///
  /// In id, this message translates to:
  /// **'Diterima'**
  String get appealStatusAccepted;

  /// No description provided for @appealStatusRejected.
  ///
  /// In id, this message translates to:
  /// **'Ditolak'**
  String get appealStatusRejected;

  /// No description provided for @appealTargetSanction.
  ///
  /// In id, this message translates to:
  /// **'Sanksi akun'**
  String get appealTargetSanction;

  /// No description provided for @appealTargetPost.
  ///
  /// In id, this message translates to:
  /// **'Post'**
  String get appealTargetPost;

  /// No description provided for @appealTargetComment.
  ///
  /// In id, this message translates to:
  /// **'Komentar'**
  String get appealTargetComment;

  /// No description provided for @appealTargetMessage.
  ///
  /// In id, this message translates to:
  /// **'Pesan'**
  String get appealTargetMessage;

  /// No description provided for @appealDecisionNote.
  ///
  /// In id, this message translates to:
  /// **'Catatan: {note}'**
  String appealDecisionNote(String note);

  /// No description provided for @activeSanctions.
  ///
  /// In id, this message translates to:
  /// **'Sanksi aktif'**
  String get activeSanctions;

  /// No description provided for @noActiveSanctions.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada sanksi aktif.'**
  String get noActiveSanctions;

  /// No description provided for @sanctionWarning.
  ///
  /// In id, this message translates to:
  /// **'Peringatan'**
  String get sanctionWarning;

  /// No description provided for @sanctionMute.
  ///
  /// In id, this message translates to:
  /// **'Dibatasi mengirim konten'**
  String get sanctionMute;

  /// No description provided for @sanctionBan.
  ///
  /// In id, this message translates to:
  /// **'Akun diblokir'**
  String get sanctionBan;

  /// No description provided for @sanctionUntil.
  ///
  /// In id, this message translates to:
  /// **'Sampai {date}'**
  String sanctionUntil(String date);

  /// No description provided for @sanctionPermanent.
  ///
  /// In id, this message translates to:
  /// **'Tanpa batas waktu'**
  String get sanctionPermanent;

  /// No description provided for @accountAppealsSection.
  ///
  /// In id, this message translates to:
  /// **'Banding & sanksi'**
  String get accountAppealsSection;

  /// No description provided for @accountAppealsHint.
  ///
  /// In id, this message translates to:
  /// **'Lihat sanksi aktif dan status banding Anda.'**
  String get accountAppealsHint;

  /// No description provided for @notifAppealAccepted.
  ///
  /// In id, this message translates to:
  /// **'Banding Anda diterima'**
  String get notifAppealAccepted;

  /// No description provided for @notifAppealRejected.
  ///
  /// In id, this message translates to:
  /// **'Banding Anda ditolak'**
  String get notifAppealRejected;

  /// No description provided for @notificationSettings.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi'**
  String get notificationSettings;

  /// No description provided for @notificationSettingsHint.
  ///
  /// In id, this message translates to:
  /// **'Atur notifikasi di aplikasi dan push per jenis, serta jam tenang.'**
  String get notificationSettingsHint;

  /// No description provided for @notifTypeReply.
  ///
  /// In id, this message translates to:
  /// **'Balasan'**
  String get notifTypeReply;

  /// No description provided for @notifTypeMention.
  ///
  /// In id, this message translates to:
  /// **'Mention'**
  String get notifTypeMention;

  /// No description provided for @notifTypeLike.
  ///
  /// In id, this message translates to:
  /// **'Suka'**
  String get notifTypeLike;

  /// No description provided for @notifTypeFollow.
  ///
  /// In id, this message translates to:
  /// **'Pengikut baru'**
  String get notifTypeFollow;

  /// No description provided for @notifTypeMessage.
  ///
  /// In id, this message translates to:
  /// **'Pesan chat'**
  String get notifTypeMessage;

  /// No description provided for @notifTypeAnnouncement.
  ///
  /// In id, this message translates to:
  /// **'Pengumuman'**
  String get notifTypeAnnouncement;

  /// No description provided for @notifTypeAppeal.
  ///
  /// In id, this message translates to:
  /// **'Banding'**
  String get notifTypeAppeal;

  /// No description provided for @notifTypeTrade.
  ///
  /// In id, this message translates to:
  /// **'Transaksi'**
  String get notifTypeTrade;

  /// No description provided for @notifTypeTradeHint.
  ///
  /// In id, this message translates to:
  /// **'Order dan transaksi saham'**
  String get notifTypeTradeHint;

  /// No description provided for @notifTypeFunds.
  ///
  /// In id, this message translates to:
  /// **'Dana'**
  String get notifTypeFunds;

  /// No description provided for @notifTypeFundsHint.
  ///
  /// In id, this message translates to:
  /// **'Setoran, penarikan, dan RDN'**
  String get notifTypeFundsHint;

  /// No description provided for @notifTypeMarket.
  ///
  /// In id, this message translates to:
  /// **'Pasar'**
  String get notifTypeMarket;

  /// No description provided for @notifTypeMarketHint.
  ///
  /// In id, this message translates to:
  /// **'Alert harga, IPO, dan aksi korporasi'**
  String get notifTypeMarketHint;

  /// No description provided for @notifTypeHostInfo.
  ///
  /// In id, this message translates to:
  /// **'Info'**
  String get notifTypeHostInfo;

  /// No description provided for @notifTypeHostInfoHint.
  ///
  /// In id, this message translates to:
  /// **'Informasi lain dari {host}'**
  String notifTypeHostInfoHint(String host);

  /// No description provided for @notifTypePromo.
  ///
  /// In id, this message translates to:
  /// **'Promo'**
  String get notifTypePromo;

  /// No description provided for @notifTypePromoHint.
  ///
  /// In id, this message translates to:
  /// **'Promo dan penawaran'**
  String get notifTypePromoHint;

  /// No description provided for @notifSectionHost.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi {host}'**
  String notifSectionHost(String host);

  /// No description provided for @notifGroupNew.
  ///
  /// In id, this message translates to:
  /// **'Baru'**
  String get notifGroupNew;

  /// No description provided for @notifGroupEarlier.
  ///
  /// In id, this message translates to:
  /// **'Sebelumnya'**
  String get notifGroupEarlier;

  /// No description provided for @notifHostImportantHint.
  ///
  /// In id, this message translates to:
  /// **'Pesan penting dari {host} selalu dikirim, termasuk saat jam tenang.'**
  String notifHostImportantHint(String host);

  /// No description provided for @notifInApp.
  ///
  /// In id, this message translates to:
  /// **'Di aplikasi'**
  String get notifInApp;

  /// No description provided for @notifPush.
  ///
  /// In id, this message translates to:
  /// **'Push'**
  String get notifPush;

  /// No description provided for @notifSupportAlwaysOn.
  ///
  /// In id, this message translates to:
  /// **'Pesan dari CS resmi selalu dikirim.'**
  String get notifSupportAlwaysOn;

  /// No description provided for @quietHours.
  ///
  /// In id, this message translates to:
  /// **'Jam tenang'**
  String get quietHours;

  /// No description provided for @quietHoursHint.
  ///
  /// In id, this message translates to:
  /// **'Push ditunda selama jam tenang (WIB). Notifikasi di aplikasi tetap masuk.'**
  String get quietHoursHint;

  /// No description provided for @quietHoursStart.
  ///
  /// In id, this message translates to:
  /// **'Mulai'**
  String get quietHoursStart;

  /// No description provided for @quietHoursEnd.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get quietHoursEnd;

  /// No description provided for @quietHoursRange.
  ///
  /// In id, this message translates to:
  /// **'{start}–{end} WIB'**
  String quietHoursRange(String start, String end);

  /// No description provided for @notifFollowMany.
  ///
  /// In id, this message translates to:
  /// **'{name} dan {others} lainnya mulai mengikuti Anda'**
  String notifFollowMany(String name, int others);

  /// No description provided for @searchTitle.
  ///
  /// In id, this message translates to:
  /// **'Cari'**
  String get searchTitle;

  /// No description provided for @searchHint.
  ///
  /// In id, this message translates to:
  /// **'Cari post, pengguna, \$KODE, #hashtag'**
  String get searchHint;

  /// No description provided for @searchTabAll.
  ///
  /// In id, this message translates to:
  /// **'Semua'**
  String get searchTabAll;

  /// No description provided for @searchTabPosts.
  ///
  /// In id, this message translates to:
  /// **'Post'**
  String get searchTabPosts;

  /// No description provided for @searchTabUsers.
  ///
  /// In id, this message translates to:
  /// **'Pengguna'**
  String get searchTabUsers;

  /// No description provided for @searchTabStocks.
  ///
  /// In id, this message translates to:
  /// **'Saham & Indeks'**
  String get searchTabStocks;

  /// No description provided for @searchTabHashtags.
  ///
  /// In id, this message translates to:
  /// **'Hashtag'**
  String get searchTabHashtags;

  /// No description provided for @searchMinLength.
  ///
  /// In id, this message translates to:
  /// **'Ketik minimal {min} karakter.'**
  String searchMinLength(int min);

  /// No description provided for @searchNoResults.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada hasil untuk \"{query}\".'**
  String searchNoResults(String query);

  /// No description provided for @searchSeeAll.
  ///
  /// In id, this message translates to:
  /// **'Lihat semua'**
  String get searchSeeAll;

  /// No description provided for @postsLast7Days.
  ///
  /// In id, this message translates to:
  /// **'{count} post (7 hari)'**
  String postsLast7Days(int count);

  /// No description provided for @trendingHashtags.
  ///
  /// In id, this message translates to:
  /// **'Hashtag trending'**
  String get trendingHashtags;

  /// No description provided for @hashtagFeedEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada post dengan #{tag}.'**
  String hashtagFeedEmpty(String tag);

  /// No description provided for @trendingTitle.
  ///
  /// In id, this message translates to:
  /// **'Trending'**
  String get trendingTitle;

  /// No description provided for @trendingStocks.
  ///
  /// In id, this message translates to:
  /// **'Saham & Indeks'**
  String get trendingStocks;

  /// No description provided for @trendingRising.
  ///
  /// In id, this message translates to:
  /// **'Naik daun'**
  String get trendingRising;

  /// No description provided for @trendingPosts.
  ///
  /// In id, this message translates to:
  /// **'Populer'**
  String get trendingPosts;

  /// No description provided for @trendingWindowDay.
  ///
  /// In id, this message translates to:
  /// **'24 jam'**
  String get trendingWindowDay;

  /// No description provided for @trendingWindowWeek.
  ///
  /// In id, this message translates to:
  /// **'7 hari'**
  String get trendingWindowWeek;

  /// No description provided for @trendingEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada data trending.'**
  String get trendingEmpty;

  /// No description provided for @trendingPostCount.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =1{1 post} other{{count} post}}'**
  String trendingPostCount(int count);

  /// No description provided for @trendingGrowth.
  ///
  /// In id, this message translates to:
  /// **'+{percent}%'**
  String trendingGrowth(String percent);

  /// No description provided for @sentimentTitle.
  ///
  /// In id, this message translates to:
  /// **'Sentimen komunitas'**
  String get sentimentTitle;

  /// No description provided for @sentimentNoData.
  ///
  /// In id, this message translates to:
  /// **'Belum ada post berlabel sentimen.'**
  String get sentimentNoData;

  /// No description provided for @sentimentBasedOn.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =1{Dari 1 post} other{Dari {count} post}}'**
  String sentimentBasedOn(int count);

  /// No description provided for @editAction.
  ///
  /// In id, this message translates to:
  /// **'Edit'**
  String get editAction;

  /// No description provided for @editPostTitle.
  ///
  /// In id, this message translates to:
  /// **'Edit post'**
  String get editPostTitle;

  /// No description provided for @editCommentTitle.
  ///
  /// In id, this message translates to:
  /// **'Edit komentar'**
  String get editCommentTitle;

  /// No description provided for @editSaved.
  ///
  /// In id, this message translates to:
  /// **'Perubahan disimpan.'**
  String get editSaved;

  /// No description provided for @bookmarkAdd.
  ///
  /// In id, this message translates to:
  /// **'Simpan'**
  String get bookmarkAdd;

  /// No description provided for @bookmarkRemove.
  ///
  /// In id, this message translates to:
  /// **'Hapus dari simpanan'**
  String get bookmarkRemove;

  /// No description provided for @bookmarksTitle.
  ///
  /// In id, this message translates to:
  /// **'Disimpan'**
  String get bookmarksTitle;

  /// No description provided for @bookmarksEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada post yang disimpan.'**
  String get bookmarksEmpty;

  /// No description provided for @bookmarkAdded.
  ///
  /// In id, this message translates to:
  /// **'Post disimpan.'**
  String get bookmarkAdded;

  /// No description provided for @bookmarkRemoved.
  ///
  /// In id, this message translates to:
  /// **'Dihapus dari simpanan.'**
  String get bookmarkRemoved;

  /// No description provided for @reactionAdd.
  ///
  /// In id, this message translates to:
  /// **'Beri reaksi'**
  String get reactionAdd;

  /// No description provided for @shareToChat.
  ///
  /// In id, this message translates to:
  /// **'Kirim ke chat'**
  String get shareToChat;

  /// No description provided for @sharePickRoom.
  ///
  /// In id, this message translates to:
  /// **'Kirim ke…'**
  String get sharePickRoom;

  /// No description provided for @shareMessageHint.
  ///
  /// In id, this message translates to:
  /// **'Tambahkan pesan (opsional)'**
  String get shareMessageHint;

  /// No description provided for @shareSent.
  ///
  /// In id, this message translates to:
  /// **'Post dikirim ke chat.'**
  String get shareSent;

  /// No description provided for @shareNoRooms.
  ///
  /// In id, this message translates to:
  /// **'Belum ada chat. Mulai percakapan dulu.'**
  String get shareNoRooms;

  /// No description provided for @postLinkCopy.
  ///
  /// In id, this message translates to:
  /// **'Salin tautan'**
  String get postLinkCopy;

  /// No description provided for @postLinkShare.
  ///
  /// In id, this message translates to:
  /// **'Bagikan ke aplikasi lain'**
  String get postLinkShare;

  /// No description provided for @postLinkCopied.
  ///
  /// In id, this message translates to:
  /// **'Tautan disalin.'**
  String get postLinkCopied;

  /// No description provided for @postLinkUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Postingan dari tautan ini tidak tersedia.'**
  String get postLinkUnavailable;

  /// No description provided for @profileLinkCopy.
  ///
  /// In id, this message translates to:
  /// **'Salin tautan profil'**
  String get profileLinkCopy;

  /// No description provided for @profileLinkShare.
  ///
  /// In id, this message translates to:
  /// **'Bagikan profil'**
  String get profileLinkShare;

  /// No description provided for @profileLinkUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Profil dari tautan ini tidak tersedia.'**
  String get profileLinkUnavailable;

  /// No description provided for @ideaAdd.
  ///
  /// In id, this message translates to:
  /// **'Ide'**
  String get ideaAdd;

  /// No description provided for @ideaEditorTitle.
  ///
  /// In id, this message translates to:
  /// **'Jejak ide'**
  String get ideaEditorTitle;

  /// No description provided for @ideaStockLabel.
  ///
  /// In id, this message translates to:
  /// **'Kode saham'**
  String get ideaStockLabel;

  /// No description provided for @ideaStockHint.
  ///
  /// In id, this message translates to:
  /// **'Cari kode saham, mis. BBCA'**
  String get ideaStockHint;

  /// No description provided for @ideaMentionedLabel.
  ///
  /// In id, this message translates to:
  /// **'Dari tulisan'**
  String get ideaMentionedLabel;

  /// No description provided for @ideaStockMismatch.
  ///
  /// In id, this message translates to:
  /// **'Tulisan menyebut {codes}, bukan \${code}. Pilih saham yang sama atau sebutkan \${code} di tulisan.'**
  String ideaStockMismatch(String codes, String code);

  /// No description provided for @errorIdeaStockMismatch.
  ///
  /// In id, this message translates to:
  /// **'Saham di ide harus sama dengan saham yang disebut di tulisan.'**
  String get errorIdeaStockMismatch;

  /// No description provided for @ideaDirectionLabel.
  ///
  /// In id, this message translates to:
  /// **'Arah'**
  String get ideaDirectionLabel;

  /// No description provided for @ideaHorizonLabel.
  ///
  /// In id, this message translates to:
  /// **'Jangka'**
  String get ideaHorizonLabel;

  /// No description provided for @ideaHorizonDays.
  ///
  /// In id, this message translates to:
  /// **'{days} hari bursa'**
  String ideaHorizonDays(int days);

  /// No description provided for @ideaTargetLabel.
  ///
  /// In id, this message translates to:
  /// **'Target (opsional)'**
  String get ideaTargetLabel;

  /// No description provided for @ideaStopLabel.
  ///
  /// In id, this message translates to:
  /// **'Harga batas (opsional)'**
  String get ideaStopLabel;

  /// No description provided for @ideaTickHint.
  ///
  /// In id, this message translates to:
  /// **'Kelipatan {tick}'**
  String ideaTickHint(int tick);

  /// No description provided for @ideaRemove.
  ///
  /// In id, this message translates to:
  /// **'Hapus ide'**
  String get ideaRemove;

  /// No description provided for @ideaProblemStock.
  ///
  /// In id, this message translates to:
  /// **'Masukkan kode saham yang valid.'**
  String get ideaProblemStock;

  /// No description provided for @ideaProblemPrice.
  ///
  /// In id, this message translates to:
  /// **'Harga harus kelipatan {tick} sesuai fraksi harga BEI.'**
  String ideaProblemPrice(int tick);

  /// No description provided for @ideaProblemLevels.
  ///
  /// In id, this message translates to:
  /// **'Harga batas harus berada di sisi berlawanan dengan target.'**
  String get ideaProblemLevels;

  /// No description provided for @ideaInvalidDraft.
  ///
  /// In id, this message translates to:
  /// **'Lengkapi ide terlebih dahulu.'**
  String get ideaInvalidDraft;

  /// No description provided for @ideaComposeNote.
  ///
  /// In id, this message translates to:
  /// **'Pilih arah ide lewat Sentimen di bawah. Ide dinilai dari harga penutupan harian dan tidak bisa diubah setelah terbit.'**
  String get ideaComposeNote;

  /// No description provided for @ideaOpenCount.
  ///
  /// In id, this message translates to:
  /// **'{open} dari {max} ide aktif'**
  String ideaOpenCount(int open, int max);

  /// No description provided for @ideaDisclaimer.
  ///
  /// In id, this message translates to:
  /// **'Catatan pengguna, bukan rekomendasi investasi'**
  String get ideaDisclaimer;

  /// No description provided for @ideaStatusPending.
  ///
  /// In id, this message translates to:
  /// **'Menunggu harga acuan'**
  String get ideaStatusPending;

  /// No description provided for @ideaStatusOpen.
  ///
  /// In id, this message translates to:
  /// **'Berjalan'**
  String get ideaStatusOpen;

  /// No description provided for @ideaStatusTargetHit.
  ///
  /// In id, this message translates to:
  /// **'Target tercapai'**
  String get ideaStatusTargetHit;

  /// No description provided for @ideaStatusStopHit.
  ///
  /// In id, this message translates to:
  /// **'Harga batas tersentuh'**
  String get ideaStatusStopHit;

  /// No description provided for @ideaStatusExpired.
  ///
  /// In id, this message translates to:
  /// **'Jangka berakhir'**
  String get ideaStatusExpired;

  /// No description provided for @ideaStatusClosed.
  ///
  /// In id, this message translates to:
  /// **'Ditutup penulis'**
  String get ideaStatusClosed;

  /// No description provided for @ideaStatusVoid.
  ///
  /// In id, this message translates to:
  /// **'Tidak dinilai'**
  String get ideaStatusVoid;

  /// No description provided for @ideaVoidReason.
  ///
  /// In id, this message translates to:
  /// **'{reason, select, post_removed{Postingannya sudah tidak tersedia.} suspended{Saham tidak diperdagangkan cukup lama selama jangka ide.} price_gap{Ada aksi korporasi atau lonjakan harga di luar batas auto rejection bursa.} no_data{Data harga saham ini tidak tersedia.} target_at_entry{Target sudah terlewati pada harga acuan.} stop_at_entry{Harga batas sudah terlewati pada harga acuan.} moderator{Dibatalkan moderator.} author_closed{Ditutup penulis sebelum harga acuan ditetapkan.} other{}}'**
  String ideaVoidReason(String reason);

  /// No description provided for @ideaTarget.
  ///
  /// In id, this message translates to:
  /// **'Target'**
  String get ideaTarget;

  /// No description provided for @ideaStop.
  ///
  /// In id, this message translates to:
  /// **'Batas'**
  String get ideaStop;

  /// No description provided for @ideaDaysProgress.
  ///
  /// In id, this message translates to:
  /// **'Hari {used} dari {total}'**
  String ideaDaysProgress(int used, int total);

  /// No description provided for @ideaEntry.
  ///
  /// In id, this message translates to:
  /// **'Harga acuan'**
  String get ideaEntry;

  /// No description provided for @ideaLastClose.
  ///
  /// In id, this message translates to:
  /// **'Penutupan terakhir'**
  String get ideaLastClose;

  /// No description provided for @ideaResult.
  ///
  /// In id, this message translates to:
  /// **'Harga hasil'**
  String get ideaResult;

  /// No description provided for @ideaChange.
  ///
  /// In id, this message translates to:
  /// **'Perubahan dari acuan'**
  String get ideaChange;

  /// No description provided for @ideaCloseRequested.
  ///
  /// In id, this message translates to:
  /// **'Ditutup pada harga penutupan hari bursa berikutnya.'**
  String get ideaCloseRequested;

  /// No description provided for @ideaFollow.
  ///
  /// In id, this message translates to:
  /// **'Ikuti ide'**
  String get ideaFollow;

  /// No description provided for @ideaFollowing.
  ///
  /// In id, this message translates to:
  /// **'Mengikuti ide'**
  String get ideaFollowing;

  /// No description provided for @ideaClose.
  ///
  /// In id, this message translates to:
  /// **'Tutup ide'**
  String get ideaClose;

  /// No description provided for @ideaCloseBody.
  ///
  /// In id, this message translates to:
  /// **'Ide yang sudah berjalan ditutup pada harga penutupan hari bursa berikutnya. Ide yang belum punya harga acuan langsung tidak dinilai.'**
  String get ideaCloseBody;

  /// No description provided for @notifTypeIdea.
  ///
  /// In id, this message translates to:
  /// **'Jejak ide'**
  String get notifTypeIdea;

  /// No description provided for @notifIdeasFinished.
  ///
  /// In id, this message translates to:
  /// **'{count} ide selesai dinilai'**
  String notifIdeasFinished(int count);

  /// No description provided for @errorIdeasDisabled.
  ///
  /// In id, this message translates to:
  /// **'Jejak ide belum diaktifkan.'**
  String get errorIdeasDisabled;

  /// No description provided for @errorInvalidIdea.
  ///
  /// In id, this message translates to:
  /// **'Ide tidak valid. Periksa kembali isinya.'**
  String get errorInvalidIdea;

  /// No description provided for @errorInvalidIdeaPrice.
  ///
  /// In id, this message translates to:
  /// **'Target dan harga batas harus bilangan bulat sesuai fraksi harga BEI.'**
  String get errorInvalidIdeaPrice;

  /// No description provided for @errorInvalidIdeaLevels.
  ///
  /// In id, this message translates to:
  /// **'Target harus searah dengan ide dari harga terakhir, dan harga batas di sisi sebaliknya.'**
  String get errorInvalidIdeaLevels;

  /// No description provided for @errorIdeaIndexNotAllowed.
  ///
  /// In id, this message translates to:
  /// **'Jejak ide hanya untuk saham, bukan indeks.'**
  String get errorIdeaIndexNotAllowed;

  /// No description provided for @errorIdeaStockNotMentioned.
  ///
  /// In id, this message translates to:
  /// **'Sebutkan kode saham ide di isi postingan.'**
  String get errorIdeaStockNotMentioned;

  /// No description provided for @errorIdeaNewAccount.
  ///
  /// In id, this message translates to:
  /// **'Akun baru belum bisa membuat ide.'**
  String get errorIdeaNewAccount;

  /// No description provided for @errorIdeaStockExcluded.
  ///
  /// In id, this message translates to:
  /// **'Saham ini tidak bisa dijadikan ide.'**
  String get errorIdeaStockExcluded;

  /// No description provided for @errorIdeaSpecialBoard.
  ///
  /// In id, this message translates to:
  /// **'Saham di Papan Pemantauan Khusus tidak bisa dijadikan ide.'**
  String get errorIdeaSpecialBoard;

  /// No description provided for @errorIdeaUnknownStock.
  ///
  /// In id, this message translates to:
  /// **'Belum ada data harga untuk saham ini.'**
  String get errorIdeaUnknownStock;

  /// No description provided for @errorIdeaLimit.
  ///
  /// In id, this message translates to:
  /// **'Batas ide aktif Anda sudah tercapai.'**
  String get errorIdeaLimit;

  /// No description provided for @errorIdeaNotFound.
  ///
  /// In id, this message translates to:
  /// **'Ide tidak ditemukan.'**
  String get errorIdeaNotFound;

  /// No description provided for @errorIdeaOwn.
  ///
  /// In id, this message translates to:
  /// **'Anda tidak bisa mengikuti ide sendiri.'**
  String get errorIdeaOwn;

  /// No description provided for @errorIdeaFinished.
  ///
  /// In id, this message translates to:
  /// **'Ide ini sudah selesai.'**
  String get errorIdeaFinished;

  /// No description provided for @errorIdeaFollowLimit.
  ///
  /// In id, this message translates to:
  /// **'Batas ide yang Anda ikuti sudah tercapai.'**
  String get errorIdeaFollowLimit;

  /// No description provided for @sharedPostUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Post tidak tersedia'**
  String get sharedPostUnavailable;

  /// No description provided for @imageUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Gambar tidak tersedia'**
  String get imageUnavailable;

  /// No description provided for @sharedPostLabel.
  ///
  /// In id, this message translates to:
  /// **'Post'**
  String get sharedPostLabel;

  /// No description provided for @linkOpenTitle.
  ///
  /// In id, this message translates to:
  /// **'Buka tautan?'**
  String get linkOpenTitle;

  /// No description provided for @linkOpenBody.
  ///
  /// In id, this message translates to:
  /// **'Anda akan membuka {domain} di luar aplikasi. Pastikan Anda mempercayai situs ini.'**
  String linkOpenBody(String domain);

  /// No description provided for @linkOpenAction.
  ///
  /// In id, this message translates to:
  /// **'Buka'**
  String get linkOpenAction;

  /// No description provided for @linkOpenFailed.
  ///
  /// In id, this message translates to:
  /// **'Tautan tidak bisa dibuka.'**
  String get linkOpenFailed;

  /// No description provided for @botLabel.
  ///
  /// In id, this message translates to:
  /// **'Bot'**
  String get botLabel;

  /// No description provided for @slowModeBanner.
  ///
  /// In id, this message translates to:
  /// **'Slow mode: 1 pesan tiap {seconds} detik'**
  String slowModeBanner(int seconds);

  /// No description provided for @slowModeWait.
  ///
  /// In id, this message translates to:
  /// **'Tunggu {seconds} dtk'**
  String slowModeWait(int seconds);

  /// No description provided for @pinnedMessageLabel.
  ///
  /// In id, this message translates to:
  /// **'Pesan disematkan'**
  String get pinnedMessageLabel;

  /// No description provided for @dmRequestPendingSender.
  ///
  /// In id, this message translates to:
  /// **'Pesan Anda masih berupa permintaan ({sent}/{max}). {name} perlu menerimanya sebelum Anda bisa mengirim lebih banyak.'**
  String dmRequestPendingSender(String name, int sent, int max);

  /// No description provided for @dmRequestPendingRecipient.
  ///
  /// In id, this message translates to:
  /// **'{name} mengirim permintaan pesan. Terima untuk membalas.'**
  String dmRequestPendingRecipient(String name);

  /// No description provided for @moderatedContent.
  ///
  /// In id, this message translates to:
  /// **'Konten yang dimoderasi'**
  String get moderatedContent;

  /// No description provided for @moderatedContentEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada konten Anda yang dimoderasi dalam 90 hari terakhir.'**
  String get moderatedContentEmpty;

  /// No description provided for @moderationRemoved.
  ///
  /// In id, this message translates to:
  /// **'Dihapus moderator'**
  String get moderationRemoved;

  /// No description provided for @stockCardSend.
  ///
  /// In id, this message translates to:
  /// **'Kirim kartu saham/indeks'**
  String get stockCardSend;

  /// No description provided for @stockCardHint.
  ///
  /// In id, this message translates to:
  /// **'Kode saham atau indeks, mis. BBCA, LQ45, SRI-KEHATI'**
  String get stockCardHint;

  /// No description provided for @stockCardAdd.
  ///
  /// In id, this message translates to:
  /// **'Tambah'**
  String get stockCardAdd;

  /// No description provided for @stockCardInvalid.
  ///
  /// In id, this message translates to:
  /// **'Kode saham atau indeks tidak valid'**
  String get stockCardInvalid;

  /// No description provided for @stockCardLimit.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {count} kode per pesan'**
  String stockCardLimit(int count);

  /// No description provided for @bannerOpen.
  ///
  /// In id, this message translates to:
  /// **'Selengkapnya'**
  String get bannerOpen;

  /// No description provided for @readMore.
  ///
  /// In id, this message translates to:
  /// **'Baca lebih lanjut'**
  String get readMore;

  /// No description provided for @bannerDismiss.
  ///
  /// In id, this message translates to:
  /// **'Tutup'**
  String get bannerDismiss;

  /// No description provided for @promoPopupCta.
  ///
  /// In id, this message translates to:
  /// **'Lihat'**
  String get promoPopupCta;

  /// No description provided for @promoPopupLater.
  ///
  /// In id, this message translates to:
  /// **'Nanti'**
  String get promoPopupLater;

  /// No description provided for @promoPopupClose.
  ///
  /// In id, this message translates to:
  /// **'Tutup promo'**
  String get promoPopupClose;

  /// No description provided for @promoPopupLabel.
  ///
  /// In id, this message translates to:
  /// **'Promo'**
  String get promoPopupLabel;

  /// No description provided for @draftsTitle.
  ///
  /// In id, this message translates to:
  /// **'Draf postingan'**
  String get draftsTitle;

  /// No description provided for @draftsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada draf.'**
  String get draftsEmpty;

  /// No description provided for @draftNoText.
  ///
  /// In id, this message translates to:
  /// **'(tanpa teks)'**
  String get draftNoText;

  /// No description provided for @draftSaved.
  ///
  /// In id, this message translates to:
  /// **'Draf tersimpan'**
  String get draftSaved;

  /// No description provided for @draftSavedLocally.
  ///
  /// In id, this message translates to:
  /// **'Draf tersimpan di perangkat ini'**
  String get draftSavedLocally;

  /// No description provided for @draftReplaced.
  ///
  /// In id, this message translates to:
  /// **'Draf ini diperbarui di perangkat lain; versi terbaru dimuat.'**
  String get draftReplaced;

  /// No description provided for @draftLimit.
  ///
  /// In id, this message translates to:
  /// **'Batas {count} draf tercapai. Draf ini hanya tersimpan di perangkat ini.'**
  String draftLimit(int count);

  /// No description provided for @notifMentionRoom.
  ///
  /// In id, this message translates to:
  /// **'{name} menyebut Anda di {room}'**
  String notifMentionRoom(String name, String room);

  /// No description provided for @notifFollowedPost.
  ///
  /// In id, this message translates to:
  /// **'{name} membuat postingan baru'**
  String notifFollowedPost(String name);

  /// No description provided for @notifFollowedPostMany.
  ///
  /// In id, this message translates to:
  /// **'{name} membuat {count} postingan baru'**
  String notifFollowedPostMany(String name, int count);

  /// No description provided for @notifWatchlistDigest.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan pantauan'**
  String get notifWatchlistDigest;

  /// No description provided for @notifWatchlistDigestBody.
  ///
  /// In id, this message translates to:
  /// **'{count} postingan baru tentang {stocks}{others, plural, =0{} other{, dan {others} kode lainnya}}'**
  String notifWatchlistDigestBody(int count, String stocks, int others);

  /// No description provided for @notifTargetPost.
  ///
  /// In id, this message translates to:
  /// **'Postingan'**
  String get notifTargetPost;

  /// No description provided for @notifTargetComment.
  ///
  /// In id, this message translates to:
  /// **'Komentar'**
  String get notifTargetComment;

  /// No description provided for @notifTargetMessage.
  ///
  /// In id, this message translates to:
  /// **'Pesan'**
  String get notifTargetMessage;

  /// No description provided for @notifModerationHidden.
  ///
  /// In id, this message translates to:
  /// **'{target} Anda disembunyikan moderator'**
  String notifModerationHidden(String target);

  /// No description provided for @notifModerationRemoved.
  ///
  /// In id, this message translates to:
  /// **'{target} Anda dihapus moderator'**
  String notifModerationRemoved(String target);

  /// No description provided for @notifModerationAppealable.
  ///
  /// In id, this message translates to:
  /// **'Ketuk untuk melihat detail dan mengajukan banding'**
  String get notifModerationAppealable;

  /// No description provided for @notifModerationAppealed.
  ///
  /// In id, this message translates to:
  /// **'Banding untuk konten ini sudah diajukan'**
  String get notifModerationAppealed;

  /// No description provided for @notifRoomMuted.
  ///
  /// In id, this message translates to:
  /// **'Anda dibisukan moderator di {room}'**
  String notifRoomMuted(String room);

  /// No description provided for @notifRoomUnmuted.
  ///
  /// In id, this message translates to:
  /// **'Bisu Anda di {room} dicabut'**
  String notifRoomUnmuted(String room);

  /// No description provided for @notifRoomMutedUntil.
  ///
  /// In id, this message translates to:
  /// **'Anda bisa mengirim pesan lagi setelah {time}'**
  String notifRoomMutedUntil(String time);

  /// No description provided for @notifRoomUnmutedBody.
  ///
  /// In id, this message translates to:
  /// **'Anda bisa mengirim pesan lagi di room ini'**
  String get notifRoomUnmutedBody;

  /// No description provided for @notifTypeFollowedPost.
  ///
  /// In id, this message translates to:
  /// **'Postingan akun yang diikuti'**
  String get notifTypeFollowedPost;

  /// No description provided for @notifTypeFollowedPostHint.
  ///
  /// In id, this message translates to:
  /// **'Push bawaan mati'**
  String get notifTypeFollowedPostHint;

  /// No description provided for @notifTypeWatchlistDigest.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan pantauan'**
  String get notifTypeWatchlistDigest;

  /// No description provided for @notifTypeWatchlistDigestHint.
  ///
  /// In id, this message translates to:
  /// **'Setiap hari pukul 17.05 WIB'**
  String get notifTypeWatchlistDigestHint;

  /// No description provided for @notifTypeModeration.
  ///
  /// In id, this message translates to:
  /// **'Moderasi'**
  String get notifTypeModeration;

  /// No description provided for @notifTypeModerationHint.
  ///
  /// In id, this message translates to:
  /// **'Selalu tampil di aplikasi'**
  String get notifTypeModerationHint;

  /// No description provided for @roomModeratorBadge.
  ///
  /// In id, this message translates to:
  /// **'Moderator'**
  String get roomModeratorBadge;

  /// No description provided for @roomModeratorNotice.
  ///
  /// In id, this message translates to:
  /// **'Anda moderator room ini. Tekan lama pesan anggota untuk aksi moderasi.'**
  String get roomModeratorNotice;

  /// No description provided for @roomModHide.
  ///
  /// In id, this message translates to:
  /// **'Sembunyikan pesan'**
  String get roomModHide;

  /// No description provided for @roomModMute.
  ///
  /// In id, this message translates to:
  /// **'Bisukan anggota'**
  String get roomModMute;

  /// No description provided for @roomModEscalate.
  ///
  /// In id, this message translates to:
  /// **'Eskalasi ke staf'**
  String get roomModEscalate;

  /// No description provided for @roomModHideTitle.
  ///
  /// In id, this message translates to:
  /// **'Sembunyikan pesan ini?'**
  String get roomModHideTitle;

  /// No description provided for @roomModHideBody.
  ///
  /// In id, this message translates to:
  /// **'Pesan disembunyikan dari anggota lain. Staf meninjau setiap aksi moderator dan pengirim bisa mengajukan banding.'**
  String get roomModHideBody;

  /// No description provided for @roomModMuteTitle.
  ///
  /// In id, this message translates to:
  /// **'Bisukan {name} di room ini'**
  String roomModMuteTitle(String name);

  /// No description provided for @roomModMuteBody.
  ///
  /// In id, this message translates to:
  /// **'Anggota tetap bisa membaca room, tetapi tidak bisa mengirim pesan sampai waktu bisu berakhir.'**
  String get roomModMuteBody;

  /// No description provided for @roomModEscalateTitle.
  ///
  /// In id, this message translates to:
  /// **'Eskalasi pesan ke staf'**
  String get roomModEscalateTitle;

  /// No description provided for @roomModEscalateBody.
  ///
  /// In id, this message translates to:
  /// **'Pesan dikirim ke antrean laporan staf untuk ditinjau. Pesan tetap tampil sampai staf memutuskan.'**
  String get roomModEscalateBody;

  /// No description provided for @roomModReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan'**
  String get roomModReason;

  /// No description provided for @roomModDuration.
  ///
  /// In id, this message translates to:
  /// **'Lama bisu'**
  String get roomModDuration;

  /// No description provided for @roomModNoteHint.
  ///
  /// In id, this message translates to:
  /// **'Catatan untuk staf (opsional)'**
  String get roomModNoteHint;

  /// No description provided for @roomModMinutes.
  ///
  /// In id, this message translates to:
  /// **'{minutes} menit'**
  String roomModMinutes(int minutes);

  /// No description provided for @roomModHours.
  ///
  /// In id, this message translates to:
  /// **'{hours} jam'**
  String roomModHours(int hours);

  /// No description provided for @roomModHidden.
  ///
  /// In id, this message translates to:
  /// **'Pesan disembunyikan'**
  String get roomModHidden;

  /// No description provided for @roomModMuted.
  ///
  /// In id, this message translates to:
  /// **'{name} dibisukan sampai {time}'**
  String roomModMuted(String name, String time);

  /// No description provided for @roomModEscalated.
  ///
  /// In id, this message translates to:
  /// **'Pesan dieskalasi ke staf'**
  String get roomModEscalated;

  /// No description provided for @roomModMemberMuted.
  ///
  /// In id, this message translates to:
  /// **'Dibisukan sampai {time}'**
  String roomModMemberMuted(String time);

  /// No description provided for @roomMutedBanner.
  ///
  /// In id, this message translates to:
  /// **'Moderator membisukan Anda di room ini sampai {time}. Anda tetap bisa membaca pesan.'**
  String roomMutedBanner(String time);

  /// No description provided for @roomMutedComposer.
  ///
  /// In id, this message translates to:
  /// **'Anda sedang dibisukan di room ini'**
  String get roomMutedComposer;

  /// No description provided for @errorRoomMuted.
  ///
  /// In id, this message translates to:
  /// **'Anda sedang dibisukan moderator di room ini.'**
  String get errorRoomMuted;

  /// No description provided for @errorNotRoomModerator.
  ///
  /// In id, this message translates to:
  /// **'Anda bukan lagi moderator room ini.'**
  String get errorNotRoomModerator;

  /// No description provided for @errorRoomModeratorSuspended.
  ///
  /// In id, this message translates to:
  /// **'Hak moderator Anda sedang ditangguhkan.'**
  String get errorRoomModeratorSuspended;

  /// No description provided for @errorRoomModTarget.
  ///
  /// In id, this message translates to:
  /// **'Akun resmi, moderator lain, dan pesan Anda sendiri tidak bisa dimoderasi.'**
  String get errorRoomModTarget;

  /// No description provided for @errorAlreadyModerated.
  ///
  /// In id, this message translates to:
  /// **'Aksi ini sudah dilakukan sebelumnya.'**
  String get errorAlreadyModerated;

  /// No description provided for @photo.
  ///
  /// In id, this message translates to:
  /// **'Foto'**
  String get photo;

  /// No description provided for @replyOriginalMissing.
  ///
  /// In id, this message translates to:
  /// **'Pesan yang dibalas tidak ditemukan.'**
  String get replyOriginalMissing;

  /// No description provided for @pasteImageFailed.
  ///
  /// In id, this message translates to:
  /// **'Gambar dari clipboard tidak bisa dikirim.'**
  String get pasteImageFailed;

  /// No description provided for @messageInfo.
  ///
  /// In id, this message translates to:
  /// **'Info pesan'**
  String get messageInfo;

  /// No description provided for @messageInfoRead.
  ///
  /// In id, this message translates to:
  /// **'Dibaca'**
  String get messageInfoRead;

  /// No description provided for @messageInfoDelivered.
  ///
  /// In id, this message translates to:
  /// **'Terkirim'**
  String get messageInfoDelivered;

  /// No description provided for @messageInfoReadBy.
  ///
  /// In id, this message translates to:
  /// **'Dibaca oleh'**
  String get messageInfoReadBy;

  /// No description provided for @messageInfoDeliveredTo.
  ///
  /// In id, this message translates to:
  /// **'Terkirim ke'**
  String get messageInfoDeliveredTo;

  /// No description provided for @messageInfoNotYet.
  ///
  /// In id, this message translates to:
  /// **'Belum'**
  String get messageInfoNotYet;

  /// No description provided for @messageInfoTimeUnknown.
  ///
  /// In id, this message translates to:
  /// **'Waktu tidak tercatat'**
  String get messageInfoTimeUnknown;

  /// No description provided for @messageInfoPending.
  ///
  /// In id, this message translates to:
  /// **'{count} anggota belum menerima'**
  String messageInfoPending(int count);

  /// No description provided for @messageInfoTime.
  ///
  /// In id, this message translates to:
  /// **'{day}, {time}'**
  String messageInfoTime(String day, String time);

  /// No description provided for @messageInfoFailed.
  ///
  /// In id, this message translates to:
  /// **'Info pesan tidak bisa dimuat.'**
  String get messageInfoFailed;

  /// No description provided for @copyMessage.
  ///
  /// In id, this message translates to:
  /// **'Salin'**
  String get copyMessage;

  /// No description provided for @messageCopied.
  ///
  /// In id, this message translates to:
  /// **'Pesan disalin'**
  String get messageCopied;

  /// No description provided for @moreActions.
  ///
  /// In id, this message translates to:
  /// **'Lainnya'**
  String get moreActions;

  /// No description provided for @attachmentsTooMany.
  ///
  /// In id, this message translates to:
  /// **'Maksimal 4 lampiran per pesan.'**
  String get attachmentsTooMany;

  /// No description provided for @removeAttachment.
  ///
  /// In id, this message translates to:
  /// **'Hapus lampiran'**
  String get removeAttachment;

  /// No description provided for @imageTooLarge.
  ///
  /// In id, this message translates to:
  /// **'Gambar terlalu besar untuk dikirim.'**
  String get imageTooLarge;

  /// No description provided for @imageDownload.
  ///
  /// In id, this message translates to:
  /// **'Unduh'**
  String get imageDownload;

  /// No description provided for @imageSaved.
  ///
  /// In id, this message translates to:
  /// **'Gambar disimpan'**
  String get imageSaved;

  /// No description provided for @imageSaveFailed.
  ///
  /// In id, this message translates to:
  /// **'Gambar tidak bisa diunduh.'**
  String get imageSaveFailed;

  /// No description provided for @imageOpen.
  ///
  /// In id, this message translates to:
  /// **'Lihat gambar'**
  String get imageOpen;

  /// No description provided for @imagePrevious.
  ///
  /// In id, this message translates to:
  /// **'Gambar sebelumnya'**
  String get imagePrevious;

  /// No description provided for @imageNext.
  ///
  /// In id, this message translates to:
  /// **'Gambar berikutnya'**
  String get imageNext;

  /// No description provided for @imageCounter.
  ///
  /// In id, this message translates to:
  /// **'{index} dari {count}'**
  String imageCounter(int index, int count);

  /// No description provided for @imageZoomIn.
  ///
  /// In id, this message translates to:
  /// **'Perbesar'**
  String get imageZoomIn;

  /// No description provided for @imageZoomOut.
  ///
  /// In id, this message translates to:
  /// **'Perkecil'**
  String get imageZoomOut;

  /// No description provided for @imageRotate.
  ///
  /// In id, this message translates to:
  /// **'Putar'**
  String get imageRotate;

  /// No description provided for @imageActualSize.
  ///
  /// In id, this message translates to:
  /// **'Ukuran pas layar'**
  String get imageActualSize;

  /// No description provided for @imageCopy.
  ///
  /// In id, this message translates to:
  /// **'Salin gambar'**
  String get imageCopy;

  /// No description provided for @imageCopied.
  ///
  /// In id, this message translates to:
  /// **'Gambar disalin'**
  String get imageCopied;

  /// No description provided for @imageCopyFailed.
  ///
  /// In id, this message translates to:
  /// **'Gambar tidak bisa disalin.'**
  String get imageCopyFailed;

  /// No description provided for @imageReact.
  ///
  /// In id, this message translates to:
  /// **'Beri reaksi'**
  String get imageReact;

  /// No description provided for @jumpToLatest.
  ///
  /// In id, this message translates to:
  /// **'Ke pesan terbaru'**
  String get jumpToLatest;

  /// No description provided for @jumpToLatestUnread.
  ///
  /// In id, this message translates to:
  /// **'{count} pesan baru, ke pesan terbaru'**
  String jumpToLatestUnread(int count);

  /// No description provided for @contactCall.
  ///
  /// In id, this message translates to:
  /// **'Telepon'**
  String get contactCall;

  /// No description provided for @contactSendEmail.
  ///
  /// In id, this message translates to:
  /// **'Kirim email'**
  String get contactSendEmail;

  /// No description provided for @contactCopy.
  ///
  /// In id, this message translates to:
  /// **'Salin'**
  String get contactCopy;

  /// No description provided for @contactPhoneCopied.
  ///
  /// In id, this message translates to:
  /// **'Nomor disalin'**
  String get contactPhoneCopied;

  /// No description provided for @contactEmailCopied.
  ///
  /// In id, this message translates to:
  /// **'Email disalin'**
  String get contactEmailCopied;

  /// No description provided for @helpTitle.
  ///
  /// In id, this message translates to:
  /// **'Pusat Bantuan'**
  String get helpTitle;

  /// No description provided for @helpSearchHint.
  ///
  /// In id, this message translates to:
  /// **'Cari pertanyaan, misalnya: lupa PIN'**
  String get helpSearchHint;

  /// No description provided for @helpSearchClear.
  ///
  /// In id, this message translates to:
  /// **'Hapus pencarian'**
  String get helpSearchClear;

  /// No description provided for @helpCategoryCount.
  ///
  /// In id, this message translates to:
  /// **'{count} artikel'**
  String helpCategoryCount(int count);

  /// No description provided for @helpEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada artikel bantuan.'**
  String get helpEmpty;

  /// No description provided for @helpSearchEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada artikel yang cocok dengan “{query}”.'**
  String helpSearchEmpty(String query);

  /// No description provided for @helpSearchSaved.
  ///
  /// In id, this message translates to:
  /// **'Hasil dari Pusat Bantuan yang tersimpan.'**
  String get helpSearchSaved;

  /// No description provided for @helpOffline.
  ///
  /// In id, this message translates to:
  /// **'Anda sedang offline. Menampilkan Pusat Bantuan yang tersimpan.'**
  String get helpOffline;

  /// No description provided for @helpUpdated.
  ///
  /// In id, this message translates to:
  /// **'Diperbarui {date}'**
  String helpUpdated(String date);

  /// No description provided for @helpWasHelpful.
  ///
  /// In id, this message translates to:
  /// **'Apakah ini membantu?'**
  String get helpWasHelpful;

  /// No description provided for @helpYes.
  ///
  /// In id, this message translates to:
  /// **'Ya'**
  String get helpYes;

  /// No description provided for @helpNo.
  ///
  /// In id, this message translates to:
  /// **'Tidak'**
  String get helpNo;

  /// No description provided for @helpFeedbackThanks.
  ///
  /// In id, this message translates to:
  /// **'Terima kasih atas masukan Anda.'**
  String get helpFeedbackThanks;

  /// No description provided for @helpFeedbackComment.
  ///
  /// In id, this message translates to:
  /// **'Ceritakan lebih lanjut (opsional)'**
  String get helpFeedbackComment;

  /// No description provided for @helpFeedbackSend.
  ///
  /// In id, this message translates to:
  /// **'Kirim'**
  String get helpFeedbackSend;

  /// No description provided for @helpFeedbackCommentSent.
  ///
  /// In id, this message translates to:
  /// **'Komentar Anda sudah terkirim.'**
  String get helpFeedbackCommentSent;

  /// No description provided for @helpStillNeedHelp.
  ///
  /// In id, this message translates to:
  /// **'Masih butuh bantuan?'**
  String get helpStillNeedHelp;

  /// No description provided for @helpChatCs.
  ///
  /// In id, this message translates to:
  /// **'Chat CS'**
  String get helpChatCs;

  /// No description provided for @helpAttachments.
  ///
  /// In id, this message translates to:
  /// **'Lampiran'**
  String get helpAttachments;

  /// No description provided for @helpAttachmentImage.
  ///
  /// In id, this message translates to:
  /// **'Gambar'**
  String get helpAttachmentImage;

  /// No description provided for @helpAttachmentOpen.
  ///
  /// In id, this message translates to:
  /// **'Buka lampiran {name}'**
  String helpAttachmentOpen(String name);

  /// No description provided for @helpAttachmentOpenFailed.
  ///
  /// In id, this message translates to:
  /// **'Lampiran tidak bisa dibuka. Coba lagi.'**
  String get helpAttachmentOpenFailed;

  /// No description provided for @helpSuggestionsTitle.
  ///
  /// In id, this message translates to:
  /// **'Mungkin ini membantu'**
  String get helpSuggestionsTitle;

  /// No description provided for @helpSuggestionsHint.
  ///
  /// In id, this message translates to:
  /// **'Artikel untuk topik {topic}. Bila belum terjawab, lanjutkan ke chat CS.'**
  String helpSuggestionsHint(String topic);

  /// No description provided for @helpContinueChat.
  ///
  /// In id, this message translates to:
  /// **'Lanjut chat dengan CS'**
  String get helpContinueChat;

  /// No description provided for @helpPickAnotherTopic.
  ///
  /// In id, this message translates to:
  /// **'Pilih topik lain'**
  String get helpPickAnotherTopic;

  /// No description provided for @errorHelpArticleNotFound.
  ///
  /// In id, this message translates to:
  /// **'Artikel ini sudah tidak tersedia.'**
  String get errorHelpArticleNotFound;

  /// No description provided for @errorHelpQuery.
  ///
  /// In id, this message translates to:
  /// **'Kata pencarian harus 2–100 karakter.'**
  String get errorHelpQuery;

  /// No description provided for @documentTypePdf.
  ///
  /// In id, this message translates to:
  /// **'PDF'**
  String get documentTypePdf;

  /// No description provided for @documentTypeWord.
  ///
  /// In id, this message translates to:
  /// **'Word'**
  String get documentTypeWord;

  /// No description provided for @documentTypeExcel.
  ///
  /// In id, this message translates to:
  /// **'Excel'**
  String get documentTypeExcel;

  /// No description provided for @documentTypePowerPoint.
  ///
  /// In id, this message translates to:
  /// **'PowerPoint'**
  String get documentTypePowerPoint;

  /// No description provided for @documentTypeCsv.
  ///
  /// In id, this message translates to:
  /// **'CSV'**
  String get documentTypeCsv;

  /// No description provided for @documentTypeText.
  ///
  /// In id, this message translates to:
  /// **'Teks'**
  String get documentTypeText;

  /// No description provided for @documentTypeOther.
  ///
  /// In id, this message translates to:
  /// **'Dokumen'**
  String get documentTypeOther;

  /// No description provided for @video.
  ///
  /// In id, this message translates to:
  /// **'Video'**
  String get video;

  /// No description provided for @videoPlay.
  ///
  /// In id, this message translates to:
  /// **'Putar video {duration}'**
  String videoPlay(String duration);

  /// No description provided for @videoOpenExternal.
  ///
  /// In id, this message translates to:
  /// **'Buka di pemutar video'**
  String get videoOpenExternal;

  /// No description provided for @videoPlayFailed.
  ///
  /// In id, this message translates to:
  /// **'Video tidak bisa diputar di sini. Coba lagi atau buka di pemutar video perangkat.'**
  String get videoPlayFailed;

  /// No description provided for @videoOpenFailed.
  ///
  /// In id, this message translates to:
  /// **'Video tidak bisa dibuka. Coba lagi.'**
  String get videoOpenFailed;

  /// No description provided for @videoDownload.
  ///
  /// In id, this message translates to:
  /// **'Unduh video'**
  String get videoDownload;

  /// No description provided for @videoSaved.
  ///
  /// In id, this message translates to:
  /// **'Video disimpan.'**
  String get videoSaved;

  /// No description provided for @videoDownloadFailed.
  ///
  /// In id, this message translates to:
  /// **'Video tidak bisa diunduh. Coba lagi.'**
  String get videoDownloadFailed;

  /// No description provided for @videoPause.
  ///
  /// In id, this message translates to:
  /// **'Jeda'**
  String get videoPause;

  /// No description provided for @videoResume.
  ///
  /// In id, this message translates to:
  /// **'Putar'**
  String get videoResume;

  /// No description provided for @attachmentChecking.
  ///
  /// In id, this message translates to:
  /// **'Memeriksa file…'**
  String get attachmentChecking;

  /// No description provided for @composeAttachFiles.
  ///
  /// In id, this message translates to:
  /// **'Lampirkan foto, video, atau dokumen'**
  String get composeAttachFiles;

  /// No description provided for @attachmentGroupImages.
  ///
  /// In id, this message translates to:
  /// **'Foto'**
  String get attachmentGroupImages;

  /// No description provided for @attachmentGroupVideos.
  ///
  /// In id, this message translates to:
  /// **'Video'**
  String get attachmentGroupVideos;

  /// No description provided for @attachmentGroupDocuments.
  ///
  /// In id, this message translates to:
  /// **'Dokumen'**
  String get attachmentGroupDocuments;

  /// No description provided for @attachmentFormatRejected.
  ///
  /// In id, this message translates to:
  /// **'{name} tidak bisa dikirim. Format yang diterima: {formats}.'**
  String attachmentFormatRejected(String name, String formats);

  /// No description provided for @attachmentFileTooLarge.
  ///
  /// In id, this message translates to:
  /// **'{name} terlalu besar. Batasnya {limit}.'**
  String attachmentFileTooLarge(String name, String limit);

  /// No description provided for @heicUnsupported.
  ///
  /// In id, this message translates to:
  /// **'Foto HEIC belum bisa diubah ke JPEG di perangkat ini. Simpan foto sebagai JPEG, lalu kirim lagi.'**
  String get heicUnsupported;

  /// No description provided for @errorAttachmentTooLarge.
  ///
  /// In id, this message translates to:
  /// **'Lampiran melebihi batas ukuran untuk chat ini.'**
  String get errorAttachmentTooLarge;

  /// No description provided for @errorAttachmentTooLong.
  ///
  /// In id, this message translates to:
  /// **'Video melebihi batas durasi. Kirim video yang lebih pendek.'**
  String get errorAttachmentTooLong;

  /// No description provided for @errorKindDisabled.
  ///
  /// In id, this message translates to:
  /// **'Jenis lampiran ini sedang tidak diterima di chat CS.'**
  String get errorKindDisabled;

  /// No description provided for @errorPolicyUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Daftar format lampiran belum bisa dimuat. Coba lagi sebentar lagi.'**
  String get errorPolicyUnavailable;

  /// No description provided for @errorOfficeMacro.
  ///
  /// In id, this message translates to:
  /// **'Dokumen berisi makro dan ditolak demi keamanan. Simpan ulang sebagai .docx, .xlsx, atau .pptx tanpa makro.'**
  String get errorOfficeMacro;

  /// No description provided for @errorOfficeUnsafe.
  ///
  /// In id, this message translates to:
  /// **'Dokumen berisi objek tertanam yang tidak aman sehingga ditolak.'**
  String get errorOfficeUnsafe;

  /// No description provided for @errorArchiveBomb.
  ///
  /// In id, this message translates to:
  /// **'Isi dokumen tidak wajar (terlalu banyak atau terlalu besar saat dibuka) sehingga ditolak.'**
  String get errorArchiveBomb;

  /// No description provided for @errorInvalidText.
  ///
  /// In id, this message translates to:
  /// **'File teks atau CSV harus memakai UTF-8 dan tidak boleh berisi data biner.'**
  String get errorInvalidText;

  /// No description provided for @errorInvalidVideo.
  ///
  /// In id, this message translates to:
  /// **'Video rusak atau formatnya tidak didukung. Gunakan MP4 (H.264), MOV, atau WebM.'**
  String get errorInvalidVideo;

  /// No description provided for @errorVideoTooLong.
  ///
  /// In id, this message translates to:
  /// **'Video terlalu panjang. Potong videonya, lalu kirim lagi.'**
  String get errorVideoTooLong;

  /// No description provided for @errorMalwareDetected.
  ///
  /// In id, this message translates to:
  /// **'File ditolak karena pemindai antivirus mendeteksi isi berbahaya.'**
  String get errorMalwareDetected;

  /// No description provided for @errorScannerUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Pemeriksaan file sedang tidak tersedia. Coba kirim lagi sebentar lagi.'**
  String get errorScannerUnavailable;

  /// No description provided for @supportQueueEta.
  ///
  /// In id, this message translates to:
  /// **'Perkiraan menunggu ± {minutes} menit'**
  String supportQueueEta(int minutes);

  /// No description provided for @supportIntakeTitle.
  ///
  /// In id, this message translates to:
  /// **'Sebelum mulai chat'**
  String get supportIntakeTitle;

  /// No description provided for @supportIntakeHint.
  ///
  /// In id, this message translates to:
  /// **'Jawab beberapa pertanyaan singkat agar CS bisa langsung membantu.'**
  String get supportIntakeHint;

  /// No description provided for @supportIntakeSubmit.
  ///
  /// In id, this message translates to:
  /// **'Mulai chat'**
  String get supportIntakeSubmit;

  /// No description provided for @supportIntakeOptional.
  ///
  /// In id, this message translates to:
  /// **'opsional'**
  String get supportIntakeOptional;

  /// No description provided for @supportIntakePickDate.
  ///
  /// In id, this message translates to:
  /// **'Pilih tanggal'**
  String get supportIntakePickDate;

  /// No description provided for @supportIntakeRequired.
  ///
  /// In id, this message translates to:
  /// **'Wajib diisi.'**
  String get supportIntakeRequired;

  /// No description provided for @supportIntakeTooLong.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {max} karakter.'**
  String supportIntakeTooLong(int max);

  /// No description provided for @supportIntakeNumber.
  ///
  /// In id, this message translates to:
  /// **'Isi dengan angka, misalnya 1500 atau 12,5.'**
  String get supportIntakeNumber;

  /// No description provided for @supportIntakeDate.
  ///
  /// In id, this message translates to:
  /// **'Pilih tanggal yang valid.'**
  String get supportIntakeDate;

  /// No description provided for @supportIntakeChoice.
  ///
  /// In id, this message translates to:
  /// **'Pilih salah satu.'**
  String get supportIntakeChoice;

  /// No description provided for @errorIntakeRequired.
  ///
  /// In id, this message translates to:
  /// **'Lengkapi dulu pertanyaan yang wajib diisi.'**
  String get errorIntakeRequired;

  /// No description provided for @errorInvalidIntakeAnswers.
  ///
  /// In id, this message translates to:
  /// **'Ada jawaban yang belum sesuai. Periksa lagi isian Anda.'**
  String get errorInvalidIntakeAnswers;

  /// No description provided for @supportIncidentInfo.
  ///
  /// In id, this message translates to:
  /// **'Info layanan'**
  String get supportIncidentInfo;

  /// No description provided for @supportIncidentWarning.
  ///
  /// In id, this message translates to:
  /// **'Gangguan layanan'**
  String get supportIncidentWarning;

  /// No description provided for @supportIncidentCritical.
  ///
  /// In id, this message translates to:
  /// **'Gangguan serius'**
  String get supportIncidentCritical;

  /// No description provided for @supportIncidentMore.
  ///
  /// In id, this message translates to:
  /// **'Selengkapnya'**
  String get supportIncidentMore;

  /// No description provided for @supportIncidentDismiss.
  ///
  /// In id, this message translates to:
  /// **'Tutup pemberitahuan'**
  String get supportIncidentDismiss;

  /// No description provided for @supportLeaveMessage.
  ///
  /// In id, this message translates to:
  /// **'Tinggalkan pesan'**
  String get supportLeaveMessage;

  /// No description provided for @supportLeaveMessageTitle.
  ///
  /// In id, this message translates to:
  /// **'CS sedang di luar jam layanan'**
  String get supportLeaveMessageTitle;

  /// No description provided for @supportLeaveMessageHint.
  ///
  /// In id, this message translates to:
  /// **'Tinggalkan pesan sekarang. Tiket Anda tercatat dan dibalas saat layanan buka.'**
  String get supportLeaveMessageHint;

  /// No description provided for @supportLeaveMessageArticles.
  ///
  /// In id, this message translates to:
  /// **'Sambil menunggu, artikel ini mungkin menjawab pertanyaan Anda.'**
  String get supportLeaveMessageArticles;

  /// No description provided for @supportSurveyReasons.
  ///
  /// In id, this message translates to:
  /// **'Apa yang kurang?'**
  String get supportSurveyReasons;

  /// No description provided for @supportSurveyReasonsHint.
  ///
  /// In id, this message translates to:
  /// **'Boleh pilih lebih dari satu.'**
  String get supportSurveyReasonsHint;

  /// No description provided for @supportRateBad.
  ///
  /// In id, this message translates to:
  /// **'Kurang puas'**
  String get supportRateBad;

  /// No description provided for @supportRateOkay.
  ///
  /// In id, this message translates to:
  /// **'Biasa saja'**
  String get supportRateOkay;

  /// No description provided for @supportRateGood.
  ///
  /// In id, this message translates to:
  /// **'Puas'**
  String get supportRateGood;

  /// No description provided for @supportReplySuggestions.
  ///
  /// In id, this message translates to:
  /// **'Saran balasan'**
  String get supportReplySuggestions;

  /// No description provided for @supportTranscriptDownload.
  ///
  /// In id, this message translates to:
  /// **'Unduh transkrip'**
  String get supportTranscriptDownload;

  /// No description provided for @supportTranscriptSaved.
  ///
  /// In id, this message translates to:
  /// **'Transkrip disimpan.'**
  String get supportTranscriptSaved;

  /// No description provided for @supportTranscriptTitle.
  ///
  /// In id, this message translates to:
  /// **'Transkrip chat CS'**
  String get supportTranscriptTitle;

  /// No description provided for @supportTranscriptTicket.
  ///
  /// In id, this message translates to:
  /// **'Tiket'**
  String get supportTranscriptTicket;

  /// No description provided for @supportTranscriptTopic.
  ///
  /// In id, this message translates to:
  /// **'Topik'**
  String get supportTranscriptTopic;

  /// No description provided for @supportTranscriptCreated.
  ///
  /// In id, this message translates to:
  /// **'Dibuat'**
  String get supportTranscriptCreated;

  /// No description provided for @supportTranscriptResolved.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get supportTranscriptResolved;

  /// No description provided for @supportTranscriptClosed.
  ///
  /// In id, this message translates to:
  /// **'Ditutup'**
  String get supportTranscriptClosed;

  /// No description provided for @supportTranscriptCustomer.
  ///
  /// In id, this message translates to:
  /// **'Anda'**
  String get supportTranscriptCustomer;

  /// No description provided for @supportTranscriptAgent.
  ///
  /// In id, this message translates to:
  /// **'CS'**
  String get supportTranscriptAgent;

  /// No description provided for @supportTranscriptSystem.
  ///
  /// In id, this message translates to:
  /// **'Sistem'**
  String get supportTranscriptSystem;

  /// No description provided for @supportTranscriptDeleted.
  ///
  /// In id, this message translates to:
  /// **'(pesan dihapus)'**
  String get supportTranscriptDeleted;

  /// No description provided for @supportTranscriptAttachments.
  ///
  /// In id, this message translates to:
  /// **'Lampiran'**
  String get supportTranscriptAttachments;

  /// No description provided for @supportTranscriptEmpty.
  ///
  /// In id, this message translates to:
  /// **'(belum ada pesan)'**
  String get supportTranscriptEmpty;

  /// No description provided for @supportTranscriptFilePrefix.
  ///
  /// In id, this message translates to:
  /// **'transkrip'**
  String get supportTranscriptFilePrefix;

  /// No description provided for @errorTicketActive.
  ///
  /// In id, this message translates to:
  /// **'Transkrip tersedia setelah tiket selesai.'**
  String get errorTicketActive;

  /// No description provided for @errorSurveyChanged.
  ///
  /// In id, this message translates to:
  /// **'Survei baru saja diperbarui. Tutup dialog lalu beri nilai lagi.'**
  String get errorSurveyChanged;

  /// No description provided for @guestSupportEntry.
  ///
  /// In id, this message translates to:
  /// **'Tidak bisa masuk? Hubungi CS'**
  String get guestSupportEntry;

  /// No description provided for @guestSupportTitle.
  ///
  /// In id, this message translates to:
  /// **'Hubungi CS'**
  String get guestSupportTitle;

  /// No description provided for @guestSupportFormTitle.
  ///
  /// In id, this message translates to:
  /// **'Tidak bisa masuk ke akun?'**
  String get guestSupportFormTitle;

  /// No description provided for @guestSupportFormHint.
  ///
  /// In id, this message translates to:
  /// **'Ceritakan masalahnya tanpa perlu login. CS membalas di halaman ini.'**
  String get guestSupportFormHint;

  /// No description provided for @guestSupportSecurityTitle.
  ///
  /// In id, this message translates to:
  /// **'Jaga keamanan akun Anda'**
  String get guestSupportSecurityTitle;

  /// No description provided for @guestSupportSecurityNote.
  ///
  /// In id, this message translates to:
  /// **'CS tidak pernah meminta password, PIN, atau OTP. Reset password/PIN hanya dikirim ke email yang terdaftar di akun Anda.'**
  String get guestSupportSecurityNote;

  /// No description provided for @guestSupportName.
  ///
  /// In id, this message translates to:
  /// **'Nama lengkap'**
  String get guestSupportName;

  /// No description provided for @guestSupportLoginId.
  ///
  /// In id, this message translates to:
  /// **'Login ID'**
  String get guestSupportLoginId;

  /// No description provided for @guestSupportLoginIdHint.
  ///
  /// In id, this message translates to:
  /// **'Huruf besar, misalnya BUDI01'**
  String get guestSupportLoginIdHint;

  /// No description provided for @guestSupportProblem.
  ///
  /// In id, this message translates to:
  /// **'Masalah yang dialami'**
  String get guestSupportProblem;

  /// No description provided for @guestSupportDescription.
  ///
  /// In id, this message translates to:
  /// **'Ceritakan masalahnya'**
  String get guestSupportDescription;

  /// No description provided for @guestSupportDescriptionHint.
  ///
  /// In id, this message translates to:
  /// **'Misalnya: lupa PIN setelah ganti HP. Jangan tulis password, PIN, atau OTP.'**
  String get guestSupportDescriptionHint;

  /// No description provided for @guestSupportSubmit.
  ///
  /// In id, this message translates to:
  /// **'Kirim pengaduan'**
  String get guestSupportSubmit;

  /// No description provided for @guestSupportNameRequired.
  ///
  /// In id, this message translates to:
  /// **'Isi nama Anda.'**
  String get guestSupportNameRequired;

  /// No description provided for @guestSupportNameLength.
  ///
  /// In id, this message translates to:
  /// **'Nama {min}–{max} karakter.'**
  String guestSupportNameLength(int min, int max);

  /// No description provided for @guestSupportLoginIdInvalid.
  ///
  /// In id, this message translates to:
  /// **'Login ID hanya boleh huruf A–Z, angka, titik, garis bawah, @, dan tanda hubung (maks. {max} karakter).'**
  String guestSupportLoginIdInvalid(int max);

  /// No description provided for @guestSupportProblemRequired.
  ///
  /// In id, this message translates to:
  /// **'Pilih jenis masalah.'**
  String get guestSupportProblemRequired;

  /// No description provided for @guestSupportDescriptionRequired.
  ///
  /// In id, this message translates to:
  /// **'Ceritakan masalahnya.'**
  String get guestSupportDescriptionRequired;

  /// No description provided for @guestSupportDescriptionLength.
  ///
  /// In id, this message translates to:
  /// **'Ceritakan masalahnya ({min}–{max} karakter).'**
  String guestSupportDescriptionLength(int min, int max);

  /// No description provided for @guestSupportTicket.
  ///
  /// In id, this message translates to:
  /// **'Pengaduan #{number}'**
  String guestSupportTicket(String number);

  /// No description provided for @guestSupportEnd.
  ///
  /// In id, this message translates to:
  /// **'Akhiri'**
  String get guestSupportEnd;

  /// No description provided for @guestSupportEndConfirm.
  ///
  /// In id, this message translates to:
  /// **'Akhiri pengaduan ini? Percakapan tidak bisa dibuka lagi dari perangkat ini.'**
  String get guestSupportEndConfirm;

  /// No description provided for @guestSupportReconnecting.
  ///
  /// In id, this message translates to:
  /// **'Koneksi terputus. Mencoba lagi…'**
  String get guestSupportReconnecting;

  /// No description provided for @guestSupportSessionSaved.
  ///
  /// In id, this message translates to:
  /// **'Anda bisa kembali ke percakapan ini sampai {time}.'**
  String guestSupportSessionSaved(String time);

  /// No description provided for @guestSupportSessionMemory.
  ///
  /// In id, this message translates to:
  /// **'Biarkan aplikasi tetap terbuka: percakapan ini hilang bila aplikasi ditutup. Sesi berlaku sampai {time}.'**
  String guestSupportSessionMemory(String time);

  /// No description provided for @guestSupportAttachment.
  ///
  /// In id, this message translates to:
  /// **'Lampiran bisa dibuka setelah Anda masuk ke aplikasi.'**
  String get guestSupportAttachment;

  /// No description provided for @guestSupportEndedResolved.
  ///
  /// In id, this message translates to:
  /// **'Pengaduan #{number} sudah selesai. Bila masih perlu bantuan, buat pengaduan baru.'**
  String guestSupportEndedResolved(String number);

  /// No description provided for @guestSupportEndedClosed.
  ///
  /// In id, this message translates to:
  /// **'Pengaduan #{number} sudah ditutup. Bila masih perlu bantuan, buat pengaduan baru.'**
  String guestSupportEndedClosed(String number);

  /// No description provided for @guestSupportEndedExpired.
  ///
  /// In id, this message translates to:
  /// **'Sesi pengaduan sudah berakhir. Silakan buat pengaduan baru.'**
  String get guestSupportEndedExpired;

  /// No description provided for @guestSupportEndedByYou.
  ///
  /// In id, this message translates to:
  /// **'Anda sudah mengakhiri pengaduan #{number}.'**
  String guestSupportEndedByYou(String number);

  /// No description provided for @guestSupportNew.
  ///
  /// In id, this message translates to:
  /// **'Buat pengaduan baru'**
  String get guestSupportNew;

  /// No description provided for @guestSupportDisabled.
  ///
  /// In id, this message translates to:
  /// **'Pengaduan tanpa login sedang tidak tersedia. Silakan coba lagi nanti atau hubungi kantor cabang.'**
  String get guestSupportDisabled;

  /// No description provided for @guestErrorRateLimited.
  ///
  /// In id, this message translates to:
  /// **'Terlalu banyak pengaduan dari perangkat ini. Coba lagi nanti.'**
  String get guestErrorRateLimited;

  /// No description provided for @guestErrorLoginLimit.
  ///
  /// In id, this message translates to:
  /// **'Pengaduan untuk Login ID ini sudah banyak hari ini. Coba lagi besok atau hubungi kantor cabang.'**
  String get guestErrorLoginLimit;

  /// No description provided for @guestErrorMessageRate.
  ///
  /// In id, this message translates to:
  /// **'Terlalu banyak pesan. Tunggu sebentar lalu kirim lagi.'**
  String get guestErrorMessageRate;

  /// No description provided for @guestErrorTicketNotActive.
  ///
  /// In id, this message translates to:
  /// **'Pengaduan ini sudah selesai. Buat pengaduan baru bila masih perlu bantuan.'**
  String get guestErrorTicketNotActive;

  /// No description provided for @guestErrorSessionExpired.
  ///
  /// In id, this message translates to:
  /// **'Sesi pengaduan sudah berakhir. Silakan buat pengaduan baru.'**
  String get guestErrorSessionExpired;

  /// No description provided for @guestErrorInvalidMessage.
  ///
  /// In id, this message translates to:
  /// **'Pesan 1–{max} karakter.'**
  String guestErrorInvalidMessage(int max);

  /// No description provided for @feedForYou.
  ///
  /// In id, this message translates to:
  /// **'Untuk Anda'**
  String get feedForYou;

  /// No description provided for @feedTop.
  ///
  /// In id, this message translates to:
  /// **'Teratas'**
  String get feedTop;

  /// No description provided for @feedMedia.
  ///
  /// In id, this message translates to:
  /// **'Grafik & media'**
  String get feedMedia;

  /// No description provided for @feedOfficial.
  ///
  /// In id, this message translates to:
  /// **'Resmi'**
  String get feedOfficial;

  /// No description provided for @feedForYouEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada rekomendasi. Ikuti akun, saham, atau indeks agar feed ini makin pas.'**
  String get feedForYouEmpty;

  /// No description provided for @feedOfficialEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada post dari akun resmi.'**
  String get feedOfficialEmpty;

  /// No description provided for @feedMediaEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada grafik atau gambar di sini.'**
  String get feedMediaEmpty;

  /// No description provided for @feedWatchlistEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada diskusi untuk saham atau indeks di watchlist Anda.'**
  String get feedWatchlistEmpty;

  /// No description provided for @whoToFollow.
  ///
  /// In id, this message translates to:
  /// **'Akun untuk diikuti'**
  String get whoToFollow;

  /// No description provided for @whoToFollowEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada saran akun saat ini.'**
  String get whoToFollowEmpty;

  /// No description provided for @followedByMutual.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =1{Diikuti 1 akun yang Anda ikuti} other{Diikuti {count} akun yang Anda ikuti}}'**
  String followedByMutual(int count);

  /// No description provided for @officialAccount.
  ///
  /// In id, this message translates to:
  /// **'Akun resmi'**
  String get officialAccount;

  /// No description provided for @marketMoodTitle.
  ///
  /// In id, this message translates to:
  /// **'Mood pasar'**
  String get marketMoodTitle;

  /// No description provided for @marketMoodBullish.
  ///
  /// In id, this message translates to:
  /// **'Cenderung bullish'**
  String get marketMoodBullish;

  /// No description provided for @marketMoodBearish.
  ///
  /// In id, this message translates to:
  /// **'Cenderung bearish'**
  String get marketMoodBearish;

  /// No description provided for @marketMoodMixed.
  ///
  /// In id, this message translates to:
  /// **'Berimbang'**
  String get marketMoodMixed;

  /// No description provided for @postsToday.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =0{Belum ada post hari ini} =1{1 post hari ini} other{{count} post hari ini}}'**
  String postsToday(int count);

  /// No description provided for @bullishShare.
  ///
  /// In id, this message translates to:
  /// **'{pct}% bullish'**
  String bullishShare(int pct);

  /// No description provided for @viewAllComments.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =1{Lihat 1 komentar} other{Lihat semua {count} komentar}}'**
  String viewAllComments(int count);

  /// No description provided for @composeQuickImage.
  ///
  /// In id, this message translates to:
  /// **'Gambar'**
  String get composeQuickImage;

  /// No description provided for @composeQuickPoll.
  ///
  /// In id, this message translates to:
  /// **'Polling'**
  String get composeQuickPoll;

  /// No description provided for @composeQuickCashtag.
  ///
  /// In id, this message translates to:
  /// **'Saham/Indeks'**
  String get composeQuickCashtag;

  /// No description provided for @groupEventYou.
  ///
  /// In id, this message translates to:
  /// **'Anda'**
  String get groupEventYou;

  /// No description provided for @groupEventYouObject.
  ///
  /// In id, this message translates to:
  /// **'Anda'**
  String get groupEventYouObject;

  /// No description provided for @groupEventAdded.
  ///
  /// In id, this message translates to:
  /// **'{actor} menambahkan {targets}'**
  String groupEventAdded(String actor, String targets);

  /// No description provided for @groupEventMore.
  ///
  /// In id, this message translates to:
  /// **'{names} dan {count} lainnya'**
  String groupEventMore(String names, int count);

  /// No description provided for @groupEventRemoved.
  ///
  /// In id, this message translates to:
  /// **'{actor} mengeluarkan {target}'**
  String groupEventRemoved(String actor, String target);

  /// No description provided for @groupEventLeft.
  ///
  /// In id, this message translates to:
  /// **'{actor} keluar'**
  String groupEventLeft(String actor);

  /// No description provided for @groupEventLeftNewOwner.
  ///
  /// In id, this message translates to:
  /// **'{actor} keluar. {owner} sekarang pemilik grup'**
  String groupEventLeftNewOwner(String actor, String owner);

  /// No description provided for @groupEventPromoted.
  ///
  /// In id, this message translates to:
  /// **'{actor} menjadikan {target} admin'**
  String groupEventPromoted(String actor, String target);

  /// No description provided for @groupEventDemoted.
  ///
  /// In id, this message translates to:
  /// **'{actor} mencabut status admin {target}'**
  String groupEventDemoted(String actor, String target);

  /// No description provided for @groupEventOwnerChanged.
  ///
  /// In id, this message translates to:
  /// **'{actor} menjadikan {target} pemilik grup'**
  String groupEventOwnerChanged(String actor, String target);

  /// No description provided for @groupEventRenamed.
  ///
  /// In id, this message translates to:
  /// **'{actor} mengubah nama grup menjadi \"{name}\"'**
  String groupEventRenamed(String actor, String name);

  /// No description provided for @groupEventDescriptionChanged.
  ///
  /// In id, this message translates to:
  /// **'{actor} mengubah deskripsi grup'**
  String groupEventDescriptionChanged(String actor);

  /// No description provided for @groupEventDescriptionRemoved.
  ///
  /// In id, this message translates to:
  /// **'{actor} menghapus deskripsi grup'**
  String groupEventDescriptionRemoved(String actor);

  /// No description provided for @groupEventPhotoChanged.
  ///
  /// In id, this message translates to:
  /// **'{actor} mengubah foto grup'**
  String groupEventPhotoChanged(String actor);

  /// No description provided for @groupEventPhotoRemoved.
  ///
  /// In id, this message translates to:
  /// **'{actor} menghapus foto grup'**
  String groupEventPhotoRemoved(String actor);

  /// No description provided for @groupEventOnlyAdminsSend.
  ///
  /// In id, this message translates to:
  /// **'{actor} mengizinkan hanya admin mengirim pesan'**
  String groupEventOnlyAdminsSend(String actor);

  /// No description provided for @groupEventAllSend.
  ///
  /// In id, this message translates to:
  /// **'{actor} mengizinkan semua anggota mengirim pesan'**
  String groupEventAllSend(String actor);

  /// No description provided for @groupEventOnlyAdminsEdit.
  ///
  /// In id, this message translates to:
  /// **'{actor} mengizinkan hanya admin mengubah info grup'**
  String groupEventOnlyAdminsEdit(String actor);

  /// No description provided for @groupEventAllEdit.
  ///
  /// In id, this message translates to:
  /// **'{actor} mengizinkan semua anggota mengubah info grup'**
  String groupEventAllEdit(String actor);

  /// No description provided for @groupInfo.
  ///
  /// In id, this message translates to:
  /// **'Info grup'**
  String get groupInfo;

  /// No description provided for @groupDescription.
  ///
  /// In id, this message translates to:
  /// **'Deskripsi'**
  String get groupDescription;

  /// No description provided for @groupDescriptionEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada deskripsi grup'**
  String get groupDescriptionEmpty;

  /// No description provided for @groupEditInfo.
  ///
  /// In id, this message translates to:
  /// **'Ubah info grup'**
  String get groupEditInfo;

  /// No description provided for @groupChangePhoto.
  ///
  /// In id, this message translates to:
  /// **'Ganti foto grup'**
  String get groupChangePhoto;

  /// No description provided for @groupRemovePhoto.
  ///
  /// In id, this message translates to:
  /// **'Hapus foto grup'**
  String get groupRemovePhoto;

  /// No description provided for @groupSettings.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan grup'**
  String get groupSettings;

  /// No description provided for @groupOnlyAdminsSend.
  ///
  /// In id, this message translates to:
  /// **'Hanya admin yang bisa mengirim pesan'**
  String get groupOnlyAdminsSend;

  /// No description provided for @groupOnlyAdminsEdit.
  ///
  /// In id, this message translates to:
  /// **'Hanya admin yang bisa mengubah info grup'**
  String get groupOnlyAdminsEdit;

  /// No description provided for @groupAddMembers.
  ///
  /// In id, this message translates to:
  /// **'Tambah anggota'**
  String get groupAddMembers;

  /// No description provided for @groupAdd.
  ///
  /// In id, this message translates to:
  /// **'Tambah'**
  String get groupAdd;

  /// No description provided for @groupRoleOwner.
  ///
  /// In id, this message translates to:
  /// **'Pemilik grup'**
  String get groupRoleOwner;

  /// No description provided for @groupRoleAdmin.
  ///
  /// In id, this message translates to:
  /// **'Admin'**
  String get groupRoleAdmin;

  /// No description provided for @groupMakeAdmin.
  ///
  /// In id, this message translates to:
  /// **'Jadikan admin'**
  String get groupMakeAdmin;

  /// No description provided for @groupDismissAdmin.
  ///
  /// In id, this message translates to:
  /// **'Cabut status admin'**
  String get groupDismissAdmin;

  /// No description provided for @groupRemoveMember.
  ///
  /// In id, this message translates to:
  /// **'Keluarkan dari grup'**
  String get groupRemoveMember;

  /// No description provided for @groupMakeOwner.
  ///
  /// In id, this message translates to:
  /// **'Jadikan pemilik grup'**
  String get groupMakeOwner;

  /// No description provided for @groupViewProfile.
  ///
  /// In id, this message translates to:
  /// **'Lihat profil'**
  String get groupViewProfile;

  /// No description provided for @groupRemoveConfirm.
  ///
  /// In id, this message translates to:
  /// **'Keluarkan {name} dari grup?'**
  String groupRemoveConfirm(String name);

  /// No description provided for @groupMakeOwnerConfirm.
  ///
  /// In id, this message translates to:
  /// **'Jadikan {name} pemilik grup? Anda akan menjadi admin.'**
  String groupMakeOwnerConfirm(String name);

  /// No description provided for @groupLeave.
  ///
  /// In id, this message translates to:
  /// **'Keluar dari grup'**
  String get groupLeave;

  /// No description provided for @groupLeaveConfirm.
  ///
  /// In id, this message translates to:
  /// **'Keluar dari grup ini?'**
  String get groupLeaveConfirm;

  /// No description provided for @groupAdminsOnlyNotice.
  ///
  /// In id, this message translates to:
  /// **'Hanya admin yang bisa mengirim pesan di grup ini.'**
  String get groupAdminsOnlyNotice;

  /// No description provided for @groupRemovedNotice.
  ///
  /// In id, this message translates to:
  /// **'Anda bukan lagi anggota grup ini.'**
  String get groupRemovedNotice;

  /// No description provided for @errorGroupAdminsOnly.
  ///
  /// In id, this message translates to:
  /// **'Hanya admin yang bisa mengirim pesan di grup ini.'**
  String get errorGroupAdminsOnly;

  /// No description provided for @errorGroupAdminsOnlyEdit.
  ///
  /// In id, this message translates to:
  /// **'Hanya admin yang bisa mengubah info grup.'**
  String get errorGroupAdminsOnlyEdit;

  /// No description provided for @errorGroupMemberNotFound.
  ///
  /// In id, this message translates to:
  /// **'Orang ini bukan lagi anggota grup.'**
  String get errorGroupMemberNotFound;

  /// No description provided for @notifTypeWatchlistDigestHintAt.
  ///
  /// In id, this message translates to:
  /// **'Setiap hari pukul {hour}.{minute} WIB'**
  String notifTypeWatchlistDigestHintAt(String hour, String minute);

  /// No description provided for @followBack.
  ///
  /// In id, this message translates to:
  /// **'Ikuti balik'**
  String get followBack;

  /// No description provided for @followersEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pengikut.'**
  String get followersEmpty;

  /// No description provided for @followingEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum mengikuti siapa pun.'**
  String get followingEmpty;

  /// No description provided for @indexLabel.
  ///
  /// In id, this message translates to:
  /// **'Indeks'**
  String get indexLabel;

  /// No description provided for @indexFeedEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada diskusi tentang \${code}.'**
  String indexFeedEmpty(String code);

  /// No description provided for @indexAliases.
  ///
  /// In id, this message translates to:
  /// **'Juga ditulis {aliases}'**
  String indexAliases(String aliases);

  /// No description provided for @indexRoomClosed.
  ///
  /// In id, this message translates to:
  /// **'Room ditutup'**
  String get indexRoomClosed;

  /// No description provided for @indexListEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada indeks.'**
  String get indexListEmpty;

  /// No description provided for @indexBullishPct.
  ///
  /// In id, this message translates to:
  /// **'{pct}% bullish'**
  String indexBullishPct(int pct);

  /// No description provided for @errorRoomDisabled.
  ///
  /// In id, this message translates to:
  /// **'Room diskusi untuk kode ini sedang ditutup.'**
  String get errorRoomDisabled;

  /// No description provided for @errorFeedFilter.
  ///
  /// In id, this message translates to:
  /// **'Tab feed ini sedang tidak tersedia.'**
  String get errorFeedFilter;

  /// No description provided for @pinChat.
  ///
  /// In id, this message translates to:
  /// **'Sematkan chat'**
  String get pinChat;

  /// No description provided for @unpinChat.
  ///
  /// In id, this message translates to:
  /// **'Lepas sematan'**
  String get unpinChat;

  /// No description provided for @errorPinLimit.
  ///
  /// In id, this message translates to:
  /// **'Batas chat yang disematkan sudah tercapai. Lepas sematan chat lain terlebih dahulu.'**
  String get errorPinLimit;

  /// No description provided for @hideChat.
  ///
  /// In id, this message translates to:
  /// **'Hapus chat'**
  String get hideChat;

  /// No description provided for @hideChatConfirm.
  ///
  /// In id, this message translates to:
  /// **'Chat dan riwayatnya akan dihapus dari perangkat Anda. Anggota lain tidak terpengaruh.'**
  String get hideChatConfirm;

  /// No description provided for @deleteGroup.
  ///
  /// In id, this message translates to:
  /// **'Hapus grup'**
  String get deleteGroup;

  /// No description provided for @deleteGroupConfirm.
  ///
  /// In id, this message translates to:
  /// **'Grup akan dihapus untuk semua anggota dan tidak bisa dikembalikan.'**
  String get deleteGroupConfirm;

  /// No description provided for @chatHiddenNotice.
  ///
  /// In id, this message translates to:
  /// **'Chat ini sudah dihapus dari daftar Anda.'**
  String get chatHiddenNotice;

  /// No description provided for @groupDeletedNotice.
  ///
  /// In id, this message translates to:
  /// **'Grup ini sudah dihapus.'**
  String get groupDeletedNotice;

  /// No description provided for @groupDeletedBy.
  ///
  /// In id, this message translates to:
  /// **'{name} menghapus grup ini.'**
  String groupDeletedBy(String name);

  /// No description provided for @editingMessage.
  ///
  /// In id, this message translates to:
  /// **'Mengedit pesan'**
  String get editingMessage;

  /// No description provided for @cancelEdit.
  ///
  /// In id, this message translates to:
  /// **'Batal edit'**
  String get cancelEdit;

  /// No description provided for @errorCannotHideSupport.
  ///
  /// In id, this message translates to:
  /// **'Chat CS tidak bisa dihapus.'**
  String get errorCannotHideSupport;

  /// No description provided for @errorNotGroup.
  ///
  /// In id, this message translates to:
  /// **'Hanya grup yang bisa dihapus.'**
  String get errorNotGroup;

  /// No description provided for @errorSupportMessageLocked.
  ///
  /// In id, this message translates to:
  /// **'Pesan di chat CS tidak bisa diubah atau dihapus.'**
  String get errorSupportMessageLocked;

  /// No description provided for @errorNotEditable.
  ///
  /// In id, this message translates to:
  /// **'Pesan ini tidak bisa diedit.'**
  String get errorNotEditable;

  /// No description provided for @errorEditWindowClosed.
  ///
  /// In id, this message translates to:
  /// **'Batas waktu edit pesan sudah lewat.'**
  String get errorEditWindowClosed;

  /// No description provided for @chatLeftNotice.
  ///
  /// In id, this message translates to:
  /// **'Anda sudah keluar dari chat ini.'**
  String get chatLeftNotice;

  /// No description provided for @tradeShareTitle.
  ///
  /// In id, this message translates to:
  /// **'Berbagi aktivitas trade'**
  String get tradeShareTitle;

  /// No description provided for @tradeShareIntro.
  ///
  /// In id, this message translates to:
  /// **'Pelanggan Anda menerima notifikasi saat order Anda selesai (match). Informasi ini bukan rekomendasi dan tidak ada order otomatis.'**
  String get tradeShareIntro;

  /// No description provided for @tradeShareUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Fitur berbagi trade sedang tidak tersedia.'**
  String get tradeShareUnavailable;

  /// No description provided for @tradeShareStatusNone.
  ///
  /// In id, this message translates to:
  /// **'Belum mengajukan'**
  String get tradeShareStatusNone;

  /// No description provided for @tradeShareStatusPending.
  ///
  /// In id, this message translates to:
  /// **'Menunggu peninjauan'**
  String get tradeShareStatusPending;

  /// No description provided for @tradeShareStatusActive.
  ///
  /// In id, this message translates to:
  /// **'Aktif'**
  String get tradeShareStatusActive;

  /// No description provided for @tradeShareStatusPaused.
  ///
  /// In id, this message translates to:
  /// **'Dijeda'**
  String get tradeShareStatusPaused;

  /// No description provided for @tradeShareStatusSuspended.
  ///
  /// In id, this message translates to:
  /// **'Ditangguhkan'**
  String get tradeShareStatusSuspended;

  /// No description provided for @tradeShareStatusRejected.
  ///
  /// In id, this message translates to:
  /// **'Ditolak'**
  String get tradeShareStatusRejected;

  /// No description provided for @tradeShareStatusRevoked.
  ///
  /// In id, this message translates to:
  /// **'Dicabut'**
  String get tradeShareStatusRevoked;

  /// No description provided for @tradeShareStatusWithdrawn.
  ///
  /// In id, this message translates to:
  /// **'Dihentikan'**
  String get tradeShareStatusWithdrawn;

  /// No description provided for @tradeShareHintNone.
  ///
  /// In id, this message translates to:
  /// **'Ajukan untuk membagikan trade yang sudah match ke pelanggan Anda.'**
  String get tradeShareHintNone;

  /// No description provided for @tradeShareHintPending.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan Anda sedang ditinjau Kepatuhan.'**
  String get tradeShareHintPending;

  /// No description provided for @tradeShareHintActive.
  ///
  /// In id, this message translates to:
  /// **'Trade Anda dibagikan ke pelanggan {minutes} menit setelah match.'**
  String tradeShareHintActive(int minutes);

  /// No description provided for @tradeShareHintPaused.
  ///
  /// In id, this message translates to:
  /// **'Pembagian dijeda. Pelanggan tetap tercatat dan menerima lagi saat Anda melanjutkan.'**
  String get tradeShareHintPaused;

  /// No description provided for @tradeShareHintPausedSystem.
  ///
  /// In id, this message translates to:
  /// **'Dijeda otomatis karena tidak ada rekening yang bisa dibagikan.'**
  String get tradeShareHintPausedSystem;

  /// No description provided for @tradeShareHintSuspended.
  ///
  /// In id, this message translates to:
  /// **'Ditangguhkan Kepatuhan. Anda belum bisa melanjutkan sendiri.'**
  String get tradeShareHintSuspended;

  /// No description provided for @tradeShareHintRejected.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan Anda ditolak.'**
  String get tradeShareHintRejected;

  /// No description provided for @tradeShareHintRevoked.
  ///
  /// In id, this message translates to:
  /// **'Izin berbagi trade Anda dicabut.'**
  String get tradeShareHintRevoked;

  /// No description provided for @tradeShareHintWithdrawn.
  ///
  /// In id, this message translates to:
  /// **'Anda sudah berhenti membagikan trade.'**
  String get tradeShareHintWithdrawn;

  /// No description provided for @tradeShareSuspendedUntil.
  ///
  /// In id, this message translates to:
  /// **'Ditangguhkan sampai {date}.'**
  String tradeShareSuspendedUntil(String date);

  /// No description provided for @tradeShareReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan: {reason}'**
  String tradeShareReason(String reason);

  /// No description provided for @tradeShareCooldown.
  ///
  /// In id, this message translates to:
  /// **'Anda bisa mengajukan lagi mulai {date}.'**
  String tradeShareCooldown(String date);

  /// No description provided for @tradeShareChecks.
  ///
  /// In id, this message translates to:
  /// **'Syarat pengajuan'**
  String get tradeShareChecks;

  /// No description provided for @tradeShareCheckFeature.
  ///
  /// In id, this message translates to:
  /// **'Fitur berbagi trade aktif'**
  String get tradeShareCheckFeature;

  /// No description provided for @tradeShareCheckPilot.
  ///
  /// In id, this message translates to:
  /// **'Terdaftar di program pilot'**
  String get tradeShareCheckPilot;

  /// No description provided for @tradeShareCheckPilotHint.
  ///
  /// In id, this message translates to:
  /// **'Saat ini pengajuan hanya untuk nasabah undangan.'**
  String get tradeShareCheckPilotHint;

  /// No description provided for @tradeShareCheckProfile.
  ///
  /// In id, this message translates to:
  /// **'Profil nasabah biasa'**
  String get tradeShareCheckProfile;

  /// No description provided for @tradeShareCheckProfileHint.
  ///
  /// In id, this message translates to:
  /// **'Akun tamu, akun resmi, dan akun staf tidak bisa mengajukan.'**
  String get tradeShareCheckProfileHint;

  /// No description provided for @tradeShareCheckSanction.
  ///
  /// In id, this message translates to:
  /// **'Tidak sedang dalam sanksi moderasi'**
  String get tradeShareCheckSanction;

  /// No description provided for @tradeShareCheckSanctionHint.
  ///
  /// In id, this message translates to:
  /// **'Tunggu sampai sanksi moderasi Anda berakhir.'**
  String get tradeShareCheckSanctionHint;

  /// No description provided for @tradeShareCheckAge.
  ///
  /// In id, this message translates to:
  /// **'Umur profil memenuhi syarat'**
  String get tradeShareCheckAge;

  /// No description provided for @tradeShareCheckAgeHint.
  ///
  /// In id, this message translates to:
  /// **'Profil komunitas Anda belum cukup lama.'**
  String get tradeShareCheckAgeHint;

  /// No description provided for @tradeShareCheckCooldown.
  ///
  /// In id, this message translates to:
  /// **'Tidak dalam masa tunggu'**
  String get tradeShareCheckCooldown;

  /// No description provided for @tradeShareCheckAccount.
  ///
  /// In id, this message translates to:
  /// **'Punya rekening tertaut yang aktif'**
  String get tradeShareCheckAccount;

  /// No description provided for @tradeShareCheckAccountHint.
  ///
  /// In id, this message translates to:
  /// **'Masuk ke fitur komunitas dari aplikasi {host} dengan rekening Anda.'**
  String tradeShareCheckAccountHint(String host);

  /// No description provided for @tradeShareCheckTerms.
  ///
  /// In id, this message translates to:
  /// **'Syarat & Ketentuan tersedia'**
  String get tradeShareCheckTerms;

  /// No description provided for @tradeShareCheckTermsHint.
  ///
  /// In id, this message translates to:
  /// **'Syarat & Ketentuan belum diterbitkan.'**
  String get tradeShareCheckTermsHint;

  /// No description provided for @tradeShareAccounts.
  ///
  /// In id, this message translates to:
  /// **'Rekening yang dibagikan'**
  String get tradeShareAccounts;

  /// No description provided for @tradeShareAccountsHint.
  ///
  /// In id, this message translates to:
  /// **'Hanya rekening aktif yang bisa dipilih.'**
  String get tradeShareAccountsHint;

  /// No description provided for @tradeShareAccountActive.
  ///
  /// In id, this message translates to:
  /// **'Aktif'**
  String get tradeShareAccountActive;

  /// No description provided for @tradeShareAccountUnlinked.
  ///
  /// In id, this message translates to:
  /// **'Tidak tertaut lagi'**
  String get tradeShareAccountUnlinked;

  /// No description provided for @tradeShareAccountExpired.
  ///
  /// In id, this message translates to:
  /// **'Kedaluwarsa'**
  String get tradeShareAccountExpired;

  /// No description provided for @tradeShareAccountSharedLink.
  ///
  /// In id, this message translates to:
  /// **'Tertaut ke profil lain'**
  String get tradeShareAccountSharedLink;

  /// No description provided for @tradeShareAccountExcluded.
  ///
  /// In id, this message translates to:
  /// **'Tidak boleh dibagikan'**
  String get tradeShareAccountExcluded;

  /// No description provided for @tradeShareShowPrice.
  ///
  /// In id, this message translates to:
  /// **'Tampilkan harga'**
  String get tradeShareShowPrice;

  /// No description provided for @tradeShareShowLot.
  ///
  /// In id, this message translates to:
  /// **'Tampilkan lot'**
  String get tradeShareShowLot;

  /// No description provided for @tradeShareShowLotHint.
  ///
  /// In id, this message translates to:
  /// **'Lot memperlihatkan besar posisi Anda.'**
  String get tradeShareShowLotHint;

  /// No description provided for @tradeShareForcedHidden.
  ///
  /// In id, this message translates to:
  /// **'Disembunyikan oleh Kepatuhan'**
  String get tradeShareForcedHidden;

  /// No description provided for @tradeShareDelay.
  ///
  /// In id, this message translates to:
  /// **'Jeda notifikasi'**
  String get tradeShareDelay;

  /// No description provided for @tradeShareDelayHint.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi dikirim paling cepat {minutes} menit setelah trade.'**
  String tradeShareDelayHint(int minutes);

  /// No description provided for @tradeShareMinutes.
  ///
  /// In id, this message translates to:
  /// **'{count} menit'**
  String tradeShareMinutes(int count);

  /// No description provided for @tradeShareSubscribeMode.
  ///
  /// In id, this message translates to:
  /// **'Mode langganan'**
  String get tradeShareSubscribeMode;

  /// No description provided for @tradeShareModeAuto.
  ///
  /// In id, this message translates to:
  /// **'Otomatis'**
  String get tradeShareModeAuto;

  /// No description provided for @tradeShareModeApproval.
  ///
  /// In id, this message translates to:
  /// **'Perlu persetujuan'**
  String get tradeShareModeApproval;

  /// No description provided for @tradeShareModeApprovalHint.
  ///
  /// In id, this message translates to:
  /// **'Anda menyetujui atau menolak setiap permintaan langganan.'**
  String get tradeShareModeApprovalHint;

  /// No description provided for @tradeSharePreview.
  ///
  /// In id, this message translates to:
  /// **'Pratinjau notifikasi'**
  String get tradeSharePreview;

  /// No description provided for @tradeSharePreviewBuy.
  ///
  /// In id, this message translates to:
  /// **'{name} membeli \${stock}'**
  String tradeSharePreviewBuy(String name, String stock);

  /// No description provided for @tradeSharePreviewSell.
  ///
  /// In id, this message translates to:
  /// **'{name} menjual \${stock}'**
  String tradeSharePreviewSell(String name, String stock);

  /// No description provided for @tradeShareLots.
  ///
  /// In id, this message translates to:
  /// **'{lots} lot'**
  String tradeShareLots(String lots);

  /// No description provided for @tradeShareLotsOf.
  ///
  /// In id, this message translates to:
  /// **'{lots} dari {total} lot'**
  String tradeShareLotsOf(String lots, String total);

  /// No description provided for @tradeSharePartial.
  ///
  /// In id, this message translates to:
  /// **'sebagian'**
  String get tradeSharePartial;

  /// No description provided for @tradeShareTerms.
  ///
  /// In id, this message translates to:
  /// **'Syarat & Ketentuan Berbagi Trade'**
  String get tradeShareTerms;

  /// No description provided for @tradeShareReadTerms.
  ///
  /// In id, this message translates to:
  /// **'Baca S&K'**
  String get tradeShareReadTerms;

  /// No description provided for @tradeShareAcceptTerms.
  ///
  /// In id, this message translates to:
  /// **'Saya sudah membaca dan menyetujui Syarat & Ketentuan Berbagi Trade'**
  String get tradeShareAcceptTerms;

  /// No description provided for @tradeShareSubmit.
  ///
  /// In id, this message translates to:
  /// **'Ajukan'**
  String get tradeShareSubmit;

  /// No description provided for @tradeShareSave.
  ///
  /// In id, this message translates to:
  /// **'Simpan perubahan'**
  String get tradeShareSave;

  /// No description provided for @tradeSharePause.
  ///
  /// In id, this message translates to:
  /// **'Jeda'**
  String get tradeSharePause;

  /// No description provided for @tradeShareResume.
  ///
  /// In id, this message translates to:
  /// **'Lanjutkan'**
  String get tradeShareResume;

  /// No description provided for @tradeShareWithdraw.
  ///
  /// In id, this message translates to:
  /// **'Berhenti membagikan'**
  String get tradeShareWithdraw;

  /// No description provided for @tradeShareWithdrawConfirm.
  ///
  /// In id, this message translates to:
  /// **'Berhenti membagikan trade? Semua langganan berakhir dan Anda perlu mengajukan ulang untuk membagikan lagi.'**
  String get tradeShareWithdrawConfirm;

  /// No description provided for @tradeShareScopeTitle.
  ///
  /// In id, this message translates to:
  /// **'Ubah cakupan data?'**
  String get tradeShareScopeTitle;

  /// No description provided for @tradeShareScopeConfirm.
  ///
  /// In id, this message translates to:
  /// **'Perubahan rekening, harga, atau lot mengubah data yang dilihat pelanggan. Perubahan dicatat dan berlaku untuk order berikutnya.'**
  String get tradeShareScopeConfirm;

  /// No description provided for @tradeShareConfirm.
  ///
  /// In id, this message translates to:
  /// **'Ya, ubah'**
  String get tradeShareConfirm;

  /// No description provided for @tradeShareSubmitted.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan terkirim. Menunggu peninjauan.'**
  String get tradeShareSubmitted;

  /// No description provided for @tradeShareSaved.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan disimpan.'**
  String get tradeShareSaved;

  /// No description provided for @tradeShareMySubscribers.
  ///
  /// In id, this message translates to:
  /// **'Pelanggan saya'**
  String get tradeShareMySubscribers;

  /// No description provided for @tradeShareSubscriberCounts.
  ///
  /// In id, this message translates to:
  /// **'{active} aktif · {pending} menunggu'**
  String tradeShareSubscriberCounts(int active, int pending);

  /// No description provided for @tradeShareBadge.
  ///
  /// In id, this message translates to:
  /// **'Membagikan trade'**
  String get tradeShareBadge;

  /// No description provided for @tradeBellSubscribe.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi trade'**
  String get tradeBellSubscribe;

  /// No description provided for @tradeBellPending.
  ///
  /// In id, this message translates to:
  /// **'Menunggu persetujuan'**
  String get tradeBellPending;

  /// No description provided for @tradeBellActive.
  ///
  /// In id, this message translates to:
  /// **'Berlangganan'**
  String get tradeBellActive;

  /// No description provided for @tradeBellMuted.
  ///
  /// In id, this message translates to:
  /// **'Dibisukan'**
  String get tradeBellMuted;

  /// No description provided for @tradeBellUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi trade tidak tersedia'**
  String get tradeBellUnavailable;

  /// No description provided for @tradeMute.
  ///
  /// In id, this message translates to:
  /// **'Bisukan notifikasi trade'**
  String get tradeMute;

  /// No description provided for @tradeUnmute.
  ///
  /// In id, this message translates to:
  /// **'Aktifkan notifikasi trade'**
  String get tradeUnmute;

  /// No description provided for @tradeUnsubscribe.
  ///
  /// In id, this message translates to:
  /// **'Berhenti berlangganan'**
  String get tradeUnsubscribe;

  /// No description provided for @tradeCancelRequest.
  ///
  /// In id, this message translates to:
  /// **'Batalkan permintaan'**
  String get tradeCancelRequest;

  /// No description provided for @tradeUnsubscribeConfirm.
  ///
  /// In id, this message translates to:
  /// **'Berhenti menerima notifikasi trade dari {name}?'**
  String tradeUnsubscribeConfirm(String name);

  /// No description provided for @tradeRequestSent.
  ///
  /// In id, this message translates to:
  /// **'Permintaan dikirim. Menunggu persetujuan trader.'**
  String get tradeRequestSent;

  /// No description provided for @tradeSubscribed.
  ///
  /// In id, this message translates to:
  /// **'Anda akan menerima notifikasi trade dari {name}.'**
  String tradeSubscribed(String name);

  /// No description provided for @tradeRiskTitle.
  ///
  /// In id, this message translates to:
  /// **'Pernyataan risiko'**
  String get tradeRiskTitle;

  /// No description provided for @tradeRiskAccept.
  ///
  /// In id, this message translates to:
  /// **'Saya mengerti bahwa informasi ini bukan rekomendasi dan keputusan investasi sepenuhnya tanggung jawab saya'**
  String get tradeRiskAccept;

  /// No description provided for @tradeRiskSubscribe.
  ///
  /// In id, this message translates to:
  /// **'Setuju & berlangganan'**
  String get tradeRiskSubscribe;

  /// No description provided for @tradeNotSharingNow.
  ///
  /// In id, this message translates to:
  /// **'Trader ini sedang tidak membagikan trade.'**
  String get tradeNotSharingNow;

  /// No description provided for @tradeBlockedSelf.
  ///
  /// In id, this message translates to:
  /// **'Anda tidak bisa berlangganan diri sendiri.'**
  String get tradeBlockedSelf;

  /// No description provided for @tradeBlockedNotCustomer.
  ///
  /// In id, this message translates to:
  /// **'Hanya nasabah yang bisa berlangganan.'**
  String get tradeBlockedNotCustomer;

  /// No description provided for @tradeBlockedNoAccount.
  ///
  /// In id, this message translates to:
  /// **'Tautkan rekening {host} Anda untuk berlangganan.'**
  String tradeBlockedNoAccount(String host);

  /// No description provided for @tradeBlockedSanctioned.
  ///
  /// In id, this message translates to:
  /// **'Akun Anda sedang dalam sanksi.'**
  String get tradeBlockedSanctioned;

  /// No description provided for @tradeBlockedBlocked.
  ///
  /// In id, this message translates to:
  /// **'Tidak tersedia untuk akun ini.'**
  String get tradeBlockedBlocked;

  /// No description provided for @tradeBlockedNotFollowing.
  ///
  /// In id, this message translates to:
  /// **'Ikuti trader ini untuk berlangganan notifikasi trade.'**
  String get tradeBlockedNotFollowing;

  /// No description provided for @tradeBlockedRisk.
  ///
  /// In id, this message translates to:
  /// **'Pernyataan risiko belum tersedia.'**
  String get tradeBlockedRisk;

  /// No description provided for @tradeSubscriptionsTitle.
  ///
  /// In id, this message translates to:
  /// **'Langganan trade'**
  String get tradeSubscriptionsTitle;

  /// No description provided for @tradeSubscriptionsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Anda belum berlangganan trader mana pun.'**
  String get tradeSubscriptionsEmpty;

  /// No description provided for @tradeActivityFeed.
  ///
  /// In id, this message translates to:
  /// **'Aktivitas trade'**
  String get tradeActivityFeed;

  /// No description provided for @tradeActivityEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada aktivitas trade.'**
  String get tradeActivityEmpty;

  /// No description provided for @tradeActivityTitle.
  ///
  /// In id, this message translates to:
  /// **'Detail aktivitas trade'**
  String get tradeActivityTitle;

  /// No description provided for @tradeActivityDisclaimer.
  ///
  /// In id, this message translates to:
  /// **'Informasi ini bukan rekomendasi. Keputusan investasi sepenuhnya tanggung jawab Anda.'**
  String get tradeActivityDisclaimer;

  /// No description provided for @tradeSideBuy.
  ///
  /// In id, this message translates to:
  /// **'Beli'**
  String get tradeSideBuy;

  /// No description provided for @tradeSideSell.
  ///
  /// In id, this message translates to:
  /// **'Jual'**
  String get tradeSideSell;

  /// No description provided for @tradeActivitySide.
  ///
  /// In id, this message translates to:
  /// **'Transaksi'**
  String get tradeActivitySide;

  /// No description provided for @tradeActivityStock.
  ///
  /// In id, this message translates to:
  /// **'Saham'**
  String get tradeActivityStock;

  /// No description provided for @tradeActivityVolume.
  ///
  /// In id, this message translates to:
  /// **'Volume'**
  String get tradeActivityVolume;

  /// No description provided for @tradeActivityPrice.
  ///
  /// In id, this message translates to:
  /// **'Harga'**
  String get tradeActivityPrice;

  /// No description provided for @tradeActivityTime.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get tradeActivityTime;

  /// No description provided for @tradeActivityHidden.
  ///
  /// In id, this message translates to:
  /// **'Disembunyikan trader'**
  String get tradeActivityHidden;

  /// No description provided for @tradeActivityPartial.
  ///
  /// In id, this message translates to:
  /// **'Terisi sebagian'**
  String get tradeActivityPartial;

  /// No description provided for @tradeActivityAdditional.
  ///
  /// In id, this message translates to:
  /// **'Tambahan dari order yang sudah dilaporkan'**
  String get tradeActivityAdditional;

  /// No description provided for @tradeOpenStock.
  ///
  /// In id, this message translates to:
  /// **'Buka \${stock}'**
  String tradeOpenStock(String stock);

  /// No description provided for @tradeSubscribersTitle.
  ///
  /// In id, this message translates to:
  /// **'Pelanggan trade'**
  String get tradeSubscribersTitle;

  /// No description provided for @tradeSubscribersRequests.
  ///
  /// In id, this message translates to:
  /// **'Permintaan'**
  String get tradeSubscribersRequests;

  /// No description provided for @tradeSubscribersActive.
  ///
  /// In id, this message translates to:
  /// **'Pelanggan'**
  String get tradeSubscribersActive;

  /// No description provided for @tradeSubscribersEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pelanggan.'**
  String get tradeSubscribersEmpty;

  /// No description provided for @tradeRequestsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada permintaan langganan.'**
  String get tradeRequestsEmpty;

  /// No description provided for @tradeApprove.
  ///
  /// In id, this message translates to:
  /// **'Setujui'**
  String get tradeApprove;

  /// No description provided for @tradeDecline.
  ///
  /// In id, this message translates to:
  /// **'Tolak'**
  String get tradeDecline;

  /// No description provided for @tradeRemoveSubscriber.
  ///
  /// In id, this message translates to:
  /// **'Keluarkan'**
  String get tradeRemoveSubscriber;

  /// No description provided for @tradeRemoveSubscriberConfirm.
  ///
  /// In id, this message translates to:
  /// **'Keluarkan {name} dari pelanggan trade Anda?'**
  String tradeRemoveSubscriberConfirm(String name);

  /// No description provided for @tradeRequestExpires.
  ///
  /// In id, this message translates to:
  /// **'Kedaluwarsa {date}'**
  String tradeRequestExpires(String date);

  /// No description provided for @tradeSubscribedSince.
  ///
  /// In id, this message translates to:
  /// **'Berlangganan sejak {date}'**
  String tradeSubscribedSince(String date);

  /// No description provided for @notifTypeTradeActivity.
  ///
  /// In id, this message translates to:
  /// **'Aktivitas trade'**
  String get notifTypeTradeActivity;

  /// No description provided for @notifTypeTradeActivityHint.
  ///
  /// In id, this message translates to:
  /// **'Trade dari trader yang Anda langgan'**
  String get notifTypeTradeActivityHint;

  /// No description provided for @notifTypeTradeShare.
  ///
  /// In id, this message translates to:
  /// **'Berbagi trade'**
  String get notifTypeTradeShare;

  /// No description provided for @notifTypeTradeShareHint.
  ///
  /// In id, this message translates to:
  /// **'Status pengajuan dan permintaan langganan'**
  String get notifTypeTradeShareHint;

  /// No description provided for @notifFilterAll.
  ///
  /// In id, this message translates to:
  /// **'Semua'**
  String get notifFilterAll;

  /// No description provided for @notifFilterTrade.
  ///
  /// In id, this message translates to:
  /// **'Trade'**
  String get notifFilterTrade;

  /// No description provided for @notifTradeEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada notifikasi trade.'**
  String get notifTradeEmpty;

  /// No description provided for @notifTradeApproved.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan berbagi trade disetujui'**
  String get notifTradeApproved;

  /// No description provided for @notifTradeApprovedBody.
  ///
  /// In id, this message translates to:
  /// **'Pelanggan Anda kini menerima notifikasi trade Anda.'**
  String get notifTradeApprovedBody;

  /// No description provided for @notifTradeRejected.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan berbagi trade ditolak'**
  String get notifTradeRejected;

  /// No description provided for @notifTradeSuspended.
  ///
  /// In id, this message translates to:
  /// **'Berbagi trade ditangguhkan'**
  String get notifTradeSuspended;

  /// No description provided for @notifTradeRevoked.
  ///
  /// In id, this message translates to:
  /// **'Izin berbagi trade dicabut'**
  String get notifTradeRevoked;

  /// No description provided for @notifTradeReinstated.
  ///
  /// In id, this message translates to:
  /// **'Berbagi trade aktif kembali'**
  String get notifTradeReinstated;

  /// No description provided for @notifTradeAutoPaused.
  ///
  /// In id, this message translates to:
  /// **'Berbagi trade dijeda'**
  String get notifTradeAutoPaused;

  /// No description provided for @notifTradeAutoPausedBody.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada rekening yang bisa dibagikan.'**
  String get notifTradeAutoPausedBody;

  /// No description provided for @notifTradeAutoResumed.
  ///
  /// In id, this message translates to:
  /// **'Berbagi trade aktif kembali'**
  String get notifTradeAutoResumed;

  /// No description provided for @notifTradeAutoResumedBody.
  ///
  /// In id, this message translates to:
  /// **'Rekening Anda tertaut kembali.'**
  String get notifTradeAutoResumedBody;

  /// No description provided for @notifTradeRequest.
  ///
  /// In id, this message translates to:
  /// **'{name} ingin berlangganan trade Anda'**
  String notifTradeRequest(String name);

  /// No description provided for @notifTradeRequestBody.
  ///
  /// In id, this message translates to:
  /// **'Ketuk untuk menyetujui atau menolak.'**
  String get notifTradeRequestBody;

  /// No description provided for @notifTradeRequestApproved.
  ///
  /// In id, this message translates to:
  /// **'{name} menyetujui langganan trade Anda'**
  String notifTradeRequestApproved(String name);

  /// No description provided for @notifTradeUpdate.
  ///
  /// In id, this message translates to:
  /// **'Pembaruan berbagi trade'**
  String get notifTradeUpdate;

  /// No description provided for @errorTradeNotEligible.
  ///
  /// In id, this message translates to:
  /// **'Anda belum memenuhi syarat berbagi trade.'**
  String get errorTradeNotEligible;

  /// No description provided for @errorTradeTermsOutdated.
  ///
  /// In id, this message translates to:
  /// **'Syarat & Ketentuan sudah diperbarui. Baca dan setujui lagi.'**
  String get errorTradeTermsOutdated;

  /// No description provided for @errorTradeAlreadyApplied.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan Anda masih berjalan.'**
  String get errorTradeAlreadyApplied;

  /// No description provided for @errorTradeNotSharing.
  ///
  /// In id, this message translates to:
  /// **'Anda belum terdaftar sebagai trader.'**
  String get errorTradeNotSharing;

  /// No description provided for @errorTradeNotActive.
  ///
  /// In id, this message translates to:
  /// **'Berbagi trade tidak sedang aktif.'**
  String get errorTradeNotActive;

  /// No description provided for @errorTradeNotPaused.
  ///
  /// In id, this message translates to:
  /// **'Berbagi trade tidak sedang dijeda.'**
  String get errorTradeNotPaused;

  /// No description provided for @errorTradeNoAccounts.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada rekening aktif yang bisa dibagikan.'**
  String get errorTradeNoAccounts;

  /// No description provided for @errorTradeAccountsRequired.
  ///
  /// In id, this message translates to:
  /// **'Pilih minimal satu rekening.'**
  String get errorTradeAccountsRequired;

  /// No description provided for @errorTradeAccountNotEligible.
  ///
  /// In id, this message translates to:
  /// **'Ada rekening yang tidak bisa dibagikan.'**
  String get errorTradeAccountNotEligible;

  /// No description provided for @errorTradeInvalidDelay.
  ///
  /// In id, this message translates to:
  /// **'Jeda di luar batas yang diizinkan.'**
  String get errorTradeInvalidDelay;

  /// No description provided for @errorTradeRiskOutdated.
  ///
  /// In id, this message translates to:
  /// **'Pernyataan risiko sudah diperbarui. Baca dan setujui lagi.'**
  String get errorTradeRiskOutdated;

  /// No description provided for @errorTradeAlreadySubscribed.
  ///
  /// In id, this message translates to:
  /// **'Anda sudah berlangganan trader ini.'**
  String get errorTradeAlreadySubscribed;

  /// No description provided for @errorTradeSubscriptionLimit.
  ///
  /// In id, this message translates to:
  /// **'Anda sudah mencapai batas jumlah trader yang dilanggan.'**
  String get errorTradeSubscriptionLimit;

  /// No description provided for @errorTradeSubscriptionNotFound.
  ///
  /// In id, this message translates to:
  /// **'Langganan tidak ditemukan.'**
  String get errorTradeSubscriptionNotFound;

  /// No description provided for @errorTradeActivityNotFound.
  ///
  /// In id, this message translates to:
  /// **'Aktivitas trade tidak ditemukan.'**
  String get errorTradeActivityNotFound;

  /// No description provided for @errorTradeNotTrader.
  ///
  /// In id, this message translates to:
  /// **'Hanya trader yang bisa melihat pelanggan.'**
  String get errorTradeNotTrader;

  /// No description provided for @commentAudienceTitle.
  ///
  /// In id, this message translates to:
  /// **'Siapa yang bisa berkomentar'**
  String get commentAudienceTitle;

  /// No description provided for @commentAudienceAccountTitle.
  ///
  /// In id, this message translates to:
  /// **'Izinkan komentar dari'**
  String get commentAudienceAccountTitle;

  /// No description provided for @commentAudienceAccountHint.
  ///
  /// In id, this message translates to:
  /// **'Menjadi pilihan awal untuk postingan baru. Postingan yang sudah terbit tidak berubah.'**
  String get commentAudienceAccountHint;

  /// No description provided for @commentAudienceSection.
  ///
  /// In id, this message translates to:
  /// **'Komentar'**
  String get commentAudienceSection;

  /// No description provided for @commentAudienceEveryone.
  ///
  /// In id, this message translates to:
  /// **'Semua orang'**
  String get commentAudienceEveryone;

  /// No description provided for @commentAudienceFollowing.
  ///
  /// In id, this message translates to:
  /// **'Orang yang saya ikuti'**
  String get commentAudienceFollowing;

  /// No description provided for @commentAudienceFollowers.
  ///
  /// In id, this message translates to:
  /// **'Pengikut saya'**
  String get commentAudienceFollowers;

  /// No description provided for @commentAudienceFollowingAndFollowers.
  ///
  /// In id, this message translates to:
  /// **'Orang yang saya ikuti dan pengikut saya'**
  String get commentAudienceFollowingAndFollowers;

  /// No description provided for @commentAudienceOff.
  ///
  /// In id, this message translates to:
  /// **'Matikan komentar'**
  String get commentAudienceOff;

  /// No description provided for @commentAudienceOffHint.
  ///
  /// In id, this message translates to:
  /// **'Komentar lama disembunyikan dan muncul lagi saat komentar dinyalakan.'**
  String get commentAudienceOffHint;

  /// No description provided for @commentAudienceSaved.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan komentar disimpan.'**
  String get commentAudienceSaved;

  /// No description provided for @commentsTurnOff.
  ///
  /// In id, this message translates to:
  /// **'Matikan komentar'**
  String get commentsTurnOff;

  /// No description provided for @commentsTurnOn.
  ///
  /// In id, this message translates to:
  /// **'Nyalakan komentar'**
  String get commentsTurnOn;

  /// No description provided for @commentsManage.
  ///
  /// In id, this message translates to:
  /// **'Atur siapa yang bisa berkomentar'**
  String get commentsManage;

  /// No description provided for @commentsTurnedOff.
  ///
  /// In id, this message translates to:
  /// **'Komentar dimatikan.'**
  String get commentsTurnedOff;

  /// No description provided for @commentsTurnedOn.
  ///
  /// In id, this message translates to:
  /// **'Komentar dinyalakan.'**
  String get commentsTurnedOn;

  /// No description provided for @commentsDisabled.
  ///
  /// In id, this message translates to:
  /// **'Komentar dinonaktifkan'**
  String get commentsDisabled;

  /// No description provided for @commentsDisabledOwner.
  ///
  /// In id, this message translates to:
  /// **'Komentar dinonaktifkan. Nyalakan lagi dari menu postingan.'**
  String get commentsDisabledOwner;

  /// No description provided for @commentsOnlyFollowing.
  ///
  /// In id, this message translates to:
  /// **'Hanya orang yang diikuti {name} yang bisa berkomentar'**
  String commentsOnlyFollowing(String name);

  /// No description provided for @commentsOnlyFollowers.
  ///
  /// In id, this message translates to:
  /// **'Hanya pengikut {name} yang bisa berkomentar'**
  String commentsOnlyFollowers(String name);

  /// No description provided for @commentsOnlyFollowingAndFollowers.
  ///
  /// In id, this message translates to:
  /// **'Hanya pengikut {name} dan orang yang diikutinya yang bisa berkomentar'**
  String commentsOnlyFollowingAndFollowers(String name);

  /// No description provided for @commentsUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Anda tidak bisa berkomentar di postingan ini'**
  String get commentsUnavailable;

  /// No description provided for @errorCommentsOff.
  ///
  /// In id, this message translates to:
  /// **'Komentar untuk postingan ini sudah dinonaktifkan.'**
  String get errorCommentsOff;

  /// No description provided for @errorShareLinksDisabled.
  ///
  /// In id, this message translates to:
  /// **'Tautan berbagi belum diaktifkan.'**
  String get errorShareLinksDisabled;

  /// No description provided for @errorCommentsRestricted.
  ///
  /// In id, this message translates to:
  /// **'Anda tidak termasuk yang boleh berkomentar di postingan ini.'**
  String get errorCommentsRestricted;

  /// No description provided for @errorInvalidCommentAudience.
  ///
  /// In id, this message translates to:
  /// **'Pilihan siapa yang bisa berkomentar tidak valid.'**
  String get errorInvalidCommentAudience;

  /// No description provided for @commentsAllOffTitle.
  ///
  /// In id, this message translates to:
  /// **'Matikan komentar di semua postingan'**
  String get commentsAllOffTitle;

  /// No description provided for @commentsAllOffHint.
  ///
  /// In id, this message translates to:
  /// **'Berlaku untuk postingan lama dan baru. Komentar lama disembunyikan, tidak dihapus.'**
  String get commentsAllOffHint;

  /// No description provided for @commentsAllOffNote.
  ///
  /// In id, this message translates to:
  /// **'Komentar sedang dimatikan di semua postingan. Saat dinyalakan lagi, setiap postingan kembali ke pengaturannya masing-masing.'**
  String get commentsAllOffNote;

  /// No description provided for @commentsAllOffSaved.
  ///
  /// In id, this message translates to:
  /// **'Komentar dimatikan di semua postingan.'**
  String get commentsAllOffSaved;

  /// No description provided for @commentsAllOnSaved.
  ///
  /// In id, this message translates to:
  /// **'Komentar dinyalakan lagi. Setiap postingan kembali ke pengaturannya masing-masing.'**
  String get commentsAllOnSaved;

  /// No description provided for @commentsDisabledByAccount.
  ///
  /// In id, this message translates to:
  /// **'Komentar dimatikan untuk semua postingan Anda. Nyalakan lagi di pengaturan komunitas.'**
  String get commentsDisabledByAccount;

  /// No description provided for @commentAudienceAllOffLabel.
  ///
  /// In id, this message translates to:
  /// **'Dimatikan di pengaturan'**
  String get commentAudienceAllOffLabel;

  /// No description provided for @errorInvalidCommentSetting.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan komentar tidak valid.'**
  String get errorInvalidCommentSetting;

  /// No description provided for @noticeTitle.
  ///
  /// In id, this message translates to:
  /// **'Informasi'**
  String get noticeTitle;

  /// No description provided for @noticeUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Informasi ini tidak tersedia lagi.'**
  String get noticeUnavailable;

  /// No description provided for @noticeLevelInfo.
  ///
  /// In id, this message translates to:
  /// **'Info'**
  String get noticeLevelInfo;

  /// No description provided for @noticeLevelWarning.
  ///
  /// In id, this message translates to:
  /// **'Peringatan'**
  String get noticeLevelWarning;

  /// No description provided for @noticeLevelCritical.
  ///
  /// In id, this message translates to:
  /// **'Penting'**
  String get noticeLevelCritical;

  /// No description provided for @noticeSentAt.
  ///
  /// In id, this message translates to:
  /// **'{day}, {time}'**
  String noticeSentAt(String day, String time);

  /// No description provided for @notifNamesTwo.
  ///
  /// In id, this message translates to:
  /// **'{first} dan {second}'**
  String notifNamesTwo(String first, String second);

  /// No description provided for @notifNamesMany.
  ///
  /// In id, this message translates to:
  /// **'{first}, {second}, dan {others} lainnya'**
  String notifNamesMany(String first, String second, int others);

  /// No description provided for @notifNamesMore.
  ///
  /// In id, this message translates to:
  /// **'{first} dan {others} lainnya'**
  String notifNamesMore(String first, int others);

  /// No description provided for @notifLikedPost.
  ///
  /// In id, this message translates to:
  /// **'{names} menyukai postingan Anda'**
  String notifLikedPost(String names);

  /// No description provided for @notifLikedComment.
  ///
  /// In id, this message translates to:
  /// **'{names} menyukai komentar Anda'**
  String notifLikedComment(String names);

  /// No description provided for @notifCommentedPost.
  ///
  /// In id, this message translates to:
  /// **'{names} mengomentari postingan Anda'**
  String notifCommentedPost(String names);

  /// No description provided for @notifRepliedComment.
  ///
  /// In id, this message translates to:
  /// **'{names} membalas komentar Anda'**
  String notifRepliedComment(String names);

  /// No description provided for @notifFollowedYou.
  ///
  /// In id, this message translates to:
  /// **'{names} mulai mengikuti Anda'**
  String notifFollowedYou(String names);

  /// No description provided for @dropFilesHere.
  ///
  /// In id, this message translates to:
  /// **'Lepas file di sini untuk dikirim'**
  String get dropFilesHere;

  /// No description provided for @reactionYou.
  ///
  /// In id, this message translates to:
  /// **'Kamu'**
  String get reactionYou;

  /// No description provided for @reactionYouAndOthers.
  ///
  /// In id, this message translates to:
  /// **'Kamu dan {count} lainnya'**
  String reactionYouAndOthers(int count);

  /// No description provided for @reactionPick.
  ///
  /// In id, this message translates to:
  /// **'Pilih reaksi'**
  String get reactionPick;

  /// No description provided for @reactionsTitle.
  ///
  /// In id, this message translates to:
  /// **'Reaksi'**
  String get reactionsTitle;

  /// No description provided for @reactorsAll.
  ///
  /// In id, this message translates to:
  /// **'Semua ({count})'**
  String reactorsAll(int count);

  /// No description provided for @reactorsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada reaksi'**
  String get reactorsEmpty;

  /// No description provided for @reactorsShow.
  ///
  /// In id, this message translates to:
  /// **'Lihat yang memberi reaksi'**
  String get reactorsShow;

  /// No description provided for @errorPostReactionsUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Reaksi belum tersedia'**
  String get errorPostReactionsUnavailable;

  /// No description provided for @notifReactedPost.
  ///
  /// In id, this message translates to:
  /// **'{names} memberi reaksi {emoji} pada postingan Anda'**
  String notifReactedPost(String names, String emoji);

  /// No description provided for @infoCardAutoSummary.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan otomatis'**
  String get infoCardAutoSummary;

  /// No description provided for @quoteAction.
  ///
  /// In id, this message translates to:
  /// **'Kutip'**
  String get quoteAction;

  /// No description provided for @quoteComposeTitle.
  ///
  /// In id, this message translates to:
  /// **'Kutip post'**
  String get quoteComposeTitle;

  /// No description provided for @quoteHint.
  ///
  /// In id, this message translates to:
  /// **'Tambahkan pendapat Anda'**
  String get quoteHint;

  /// No description provided for @quotedPostUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Postingan ini tidak tersedia.'**
  String get quotedPostUnavailable;

  /// No description provided for @quotedPostLabel.
  ///
  /// In id, this message translates to:
  /// **'Postingan yang dikutip'**
  String get quotedPostLabel;

  /// No description provided for @quotesTitle.
  ///
  /// In id, this message translates to:
  /// **'Kutipan'**
  String get quotesTitle;

  /// No description provided for @quotesEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada yang mengutip postingan ini.'**
  String get quotesEmpty;

  /// No description provided for @quotesLoadMore.
  ///
  /// In id, this message translates to:
  /// **'Muat lagi'**
  String get quotesLoadMore;

  /// No description provided for @quotesShow.
  ///
  /// In id, this message translates to:
  /// **'{count, plural, =1{Lihat 1 kutipan} other{Lihat {count} kutipan}}'**
  String quotesShow(int count);

  /// No description provided for @notifTypeQuote.
  ///
  /// In id, this message translates to:
  /// **'Kutipan'**
  String get notifTypeQuote;

  /// No description provided for @notifQuotedPost.
  ///
  /// In id, this message translates to:
  /// **'{names} mengutip postingan Anda'**
  String notifQuotedPost(String names);

  /// No description provided for @errorQuotedPostNotFound.
  ///
  /// In id, this message translates to:
  /// **'Postingan yang dikutip sudah tidak tersedia.'**
  String get errorQuotedPostNotFound;

  /// No description provided for @errorQuoteNotAllowed.
  ///
  /// In id, this message translates to:
  /// **'Pemilik postingan membatasi siapa yang bisa membalas, jadi postingan ini tidak bisa dikutip.'**
  String get errorQuoteNotAllowed;

  /// No description provided for @errorQuoteUnsupported.
  ///
  /// In id, this message translates to:
  /// **'Server belum mendukung kutipan post.'**
  String get errorQuoteUnsupported;

  /// No description provided for @priceAlertsTitle.
  ///
  /// In id, this message translates to:
  /// **'Alert harga'**
  String get priceAlertsTitle;

  /// No description provided for @priceAlertSet.
  ///
  /// In id, this message translates to:
  /// **'Pasang alert'**
  String get priceAlertSet;

  /// No description provided for @priceAlertFormTitle.
  ///
  /// In id, this message translates to:
  /// **'Pasang alert {code}'**
  String priceAlertFormTitle(String code);

  /// No description provided for @priceAlertEditTitle.
  ///
  /// In id, this message translates to:
  /// **'Ubah alert {code}'**
  String priceAlertEditTitle(String code);

  /// No description provided for @priceAlertLastPrice.
  ///
  /// In id, this message translates to:
  /// **'Harga terakhir'**
  String get priceAlertLastPrice;

  /// No description provided for @priceAlertClosePrice.
  ///
  /// In id, this message translates to:
  /// **'Harga penutupan'**
  String get priceAlertClosePrice;

  /// No description provided for @priceAlertNoQuote.
  ///
  /// In id, this message translates to:
  /// **'Harga saham ini belum tersedia.'**
  String get priceAlertNoQuote;

  /// No description provided for @priceAlertSuspended.
  ///
  /// In id, this message translates to:
  /// **'Disuspensi'**
  String get priceAlertSuspended;

  /// No description provided for @priceAlertKindLabel.
  ///
  /// In id, this message translates to:
  /// **'Kondisi'**
  String get priceAlertKindLabel;

  /// No description provided for @priceAlertKindAbove.
  ///
  /// In id, this message translates to:
  /// **'Harga naik ke'**
  String get priceAlertKindAbove;

  /// No description provided for @priceAlertKindBelow.
  ///
  /// In id, this message translates to:
  /// **'Harga turun ke'**
  String get priceAlertKindBelow;

  /// No description provided for @priceAlertKindDayChange.
  ///
  /// In id, this message translates to:
  /// **'Perubahan harian'**
  String get priceAlertKindDayChange;

  /// No description provided for @priceAlertKindRefChange.
  ///
  /// In id, this message translates to:
  /// **'Dari harga acuan'**
  String get priceAlertKindRefChange;

  /// No description provided for @priceAlertTargetLabel.
  ///
  /// In id, this message translates to:
  /// **'Harga target'**
  String get priceAlertTargetLabel;

  /// No description provided for @priceAlertPercentLabel.
  ///
  /// In id, this message translates to:
  /// **'Perubahan (%)'**
  String get priceAlertPercentLabel;

  /// No description provided for @priceAlertPercentHint.
  ///
  /// In id, this message translates to:
  /// **'0,5 sampai 100'**
  String get priceAlertPercentHint;

  /// No description provided for @priceAlertRefLabel.
  ///
  /// In id, this message translates to:
  /// **'Harga acuan'**
  String get priceAlertRefLabel;

  /// No description provided for @priceAlertRefHint.
  ///
  /// In id, this message translates to:
  /// **'Misalnya harga beli Anda'**
  String get priceAlertRefHint;

  /// No description provided for @priceAlertDayChangeHint.
  ///
  /// In id, this message translates to:
  /// **'Dibandingkan dengan harga penutupan hari bursa sebelumnya.'**
  String get priceAlertDayChangeHint;

  /// No description provided for @priceAlertDirectionUp.
  ///
  /// In id, this message translates to:
  /// **'Naik'**
  String get priceAlertDirectionUp;

  /// No description provided for @priceAlertDirectionDown.
  ///
  /// In id, this message translates to:
  /// **'Turun'**
  String get priceAlertDirectionDown;

  /// No description provided for @priceAlertDirectionBoth.
  ///
  /// In id, this message translates to:
  /// **'Naik atau turun'**
  String get priceAlertDirectionBoth;

  /// No description provided for @priceAlertExpiryLabel.
  ///
  /// In id, this message translates to:
  /// **'Berlaku selama'**
  String get priceAlertExpiryLabel;

  /// No description provided for @priceAlertExpiryDays.
  ///
  /// In id, this message translates to:
  /// **'{days} hari'**
  String priceAlertExpiryDays(int days);

  /// No description provided for @priceAlertNoteLabel.
  ///
  /// In id, this message translates to:
  /// **'Catatan (opsional)'**
  String get priceAlertNoteLabel;

  /// No description provided for @priceAlertNoteHint.
  ///
  /// In id, this message translates to:
  /// **'Misalnya: cek laporan keuangan'**
  String get priceAlertNoteHint;

  /// No description provided for @priceAlertActiveCount.
  ///
  /// In id, this message translates to:
  /// **'{active} dari {max} alert aktif'**
  String priceAlertActiveCount(int active, int max);

  /// No description provided for @priceAlertLimitReached.
  ///
  /// In id, this message translates to:
  /// **'Anda sudah punya {max} alert aktif. Hapus alert lain dulu untuk memasang yang baru.'**
  String priceAlertLimitReached(int max);

  /// No description provided for @priceAlertProblemPercent.
  ///
  /// In id, this message translates to:
  /// **'Isi 0,5 sampai 100, paling banyak satu angka desimal.'**
  String get priceAlertProblemPercent;

  /// No description provided for @priceAlertProblemNote.
  ///
  /// In id, this message translates to:
  /// **'Catatan maksimal {max} karakter.'**
  String priceAlertProblemNote(int max);

  /// No description provided for @priceAlertCreated.
  ///
  /// In id, this message translates to:
  /// **'Alert {code} dipasang'**
  String priceAlertCreated(String code);

  /// No description provided for @priceAlertUpdated.
  ///
  /// In id, this message translates to:
  /// **'Alert diperbarui'**
  String get priceAlertUpdated;

  /// No description provided for @priceAlertView.
  ///
  /// In id, this message translates to:
  /// **'Lihat'**
  String get priceAlertView;

  /// No description provided for @priceAlertDisclaimer.
  ///
  /// In id, this message translates to:
  /// **'Alert dikirim lewat notifikasi saat harga memenuhi kondisi. Harga bisa sedikit tertunda, dan alert bukan rekomendasi transaksi.'**
  String get priceAlertDisclaimer;

  /// No description provided for @priceAlertsActive.
  ///
  /// In id, this message translates to:
  /// **'Aktif'**
  String get priceAlertsActive;

  /// No description provided for @priceAlertsHistory.
  ///
  /// In id, this message translates to:
  /// **'Riwayat'**
  String get priceAlertsHistory;

  /// No description provided for @priceAlertsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada alert aktif. Pasang alert dari halaman saham.'**
  String get priceAlertsEmpty;

  /// No description provided for @priceAlertsHistoryEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada riwayat alert.'**
  String get priceAlertsHistoryEmpty;

  /// No description provided for @priceAlertsUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Alert harga belum tersedia.'**
  String get priceAlertsUnavailable;

  /// No description provided for @priceAlertConditionAbove.
  ///
  /// In id, this message translates to:
  /// **'Harga ≥ {price}'**
  String priceAlertConditionAbove(String price);

  /// No description provided for @priceAlertConditionBelow.
  ///
  /// In id, this message translates to:
  /// **'Harga ≤ {price}'**
  String priceAlertConditionBelow(String price);

  /// No description provided for @priceAlertConditionDayUp.
  ///
  /// In id, this message translates to:
  /// **'Naik {percent} hari ini'**
  String priceAlertConditionDayUp(String percent);

  /// No description provided for @priceAlertConditionDayDown.
  ///
  /// In id, this message translates to:
  /// **'Turun {percent} hari ini'**
  String priceAlertConditionDayDown(String percent);

  /// No description provided for @priceAlertConditionDayBoth.
  ///
  /// In id, this message translates to:
  /// **'Naik/turun {percent} hari ini'**
  String priceAlertConditionDayBoth(String percent);

  /// No description provided for @priceAlertConditionRefUp.
  ///
  /// In id, this message translates to:
  /// **'+{percent} dari acuan {price}'**
  String priceAlertConditionRefUp(String percent, String price);

  /// No description provided for @priceAlertConditionRefDown.
  ///
  /// In id, this message translates to:
  /// **'−{percent} dari acuan {price}'**
  String priceAlertConditionRefDown(String percent, String price);

  /// No description provided for @priceAlertConditionRefBoth.
  ///
  /// In id, this message translates to:
  /// **'±{percent} dari acuan {price}'**
  String priceAlertConditionRefBoth(String percent, String price);

  /// No description provided for @priceAlertSinceRef.
  ///
  /// In id, this message translates to:
  /// **'{change} sejak acuan'**
  String priceAlertSinceRef(String change);

  /// No description provided for @priceAlertNow.
  ///
  /// In id, this message translates to:
  /// **'Sekarang {price}'**
  String priceAlertNow(String price);

  /// No description provided for @priceAlertExpiresOn.
  ///
  /// In id, this message translates to:
  /// **'Berlaku sampai {date}'**
  String priceAlertExpiresOn(String date);

  /// No description provided for @priceAlertEndedOn.
  ///
  /// In id, this message translates to:
  /// **'Berakhir {date}'**
  String priceAlertEndedOn(String date);

  /// No description provided for @priceAlertTriggeredAt.
  ///
  /// In id, this message translates to:
  /// **'Terpicu di {price} · {time}'**
  String priceAlertTriggeredAt(String price, String time);

  /// No description provided for @priceAlertStatusActive.
  ///
  /// In id, this message translates to:
  /// **'Aktif'**
  String get priceAlertStatusActive;

  /// No description provided for @priceAlertStatusTriggered.
  ///
  /// In id, this message translates to:
  /// **'Terpicu'**
  String get priceAlertStatusTriggered;

  /// No description provided for @priceAlertStatusExpired.
  ///
  /// In id, this message translates to:
  /// **'Kedaluwarsa'**
  String get priceAlertStatusExpired;

  /// No description provided for @priceAlertStatusVoid.
  ///
  /// In id, this message translates to:
  /// **'Dibatalkan'**
  String get priceAlertStatusVoid;

  /// No description provided for @priceAlertVoidCorporateAction.
  ///
  /// In id, this message translates to:
  /// **'Dibatalkan karena aksi korporasi mengubah harga acuan bursa.'**
  String get priceAlertVoidCorporateAction;

  /// No description provided for @priceAlertReactivate.
  ///
  /// In id, this message translates to:
  /// **'Aktifkan lagi'**
  String get priceAlertReactivate;

  /// No description provided for @priceAlertReactivated.
  ///
  /// In id, this message translates to:
  /// **'Alert aktif lagi'**
  String get priceAlertReactivated;

  /// No description provided for @priceAlertDeleteConfirm.
  ///
  /// In id, this message translates to:
  /// **'Hapus alert ini?'**
  String get priceAlertDeleteConfirm;

  /// No description provided for @priceAlertDeleted.
  ///
  /// In id, this message translates to:
  /// **'Alert dihapus'**
  String get priceAlertDeleted;

  /// No description provided for @notifTypePriceAlert.
  ///
  /// In id, this message translates to:
  /// **'Alert harga'**
  String get notifTypePriceAlert;

  /// No description provided for @errorPriceAlertsDisabled.
  ///
  /// In id, this message translates to:
  /// **'Alert harga belum tersedia.'**
  String get errorPriceAlertsDisabled;

  /// No description provided for @errorInvalidPriceAlert.
  ///
  /// In id, this message translates to:
  /// **'Alert tidak valid. Periksa kembali isinya.'**
  String get errorInvalidPriceAlert;

  /// No description provided for @errorAlertIndexNotAllowed.
  ///
  /// In id, this message translates to:
  /// **'Alert harga hanya untuk saham, bukan indeks.'**
  String get errorAlertIndexNotAllowed;

  /// No description provided for @errorAlertStockExcluded.
  ///
  /// In id, this message translates to:
  /// **'Saham ini tidak bisa dipasangi alert.'**
  String get errorAlertStockExcluded;

  /// No description provided for @errorInvalidAlertPrice.
  ///
  /// In id, this message translates to:
  /// **'Harga target harus sesuai fraksi harga BEI.'**
  String get errorInvalidAlertPrice;

  /// No description provided for @errorInvalidAlertPercent.
  ///
  /// In id, this message translates to:
  /// **'Persentase harus 0,5 sampai 100 dengan satu angka desimal.'**
  String get errorInvalidAlertPercent;

  /// No description provided for @errorAlertRefRequired.
  ///
  /// In id, this message translates to:
  /// **'Harga saham ini belum tersedia. Isi harga acuan sendiri.'**
  String get errorAlertRefRequired;

  /// No description provided for @errorInvalidAlertRef.
  ///
  /// In id, this message translates to:
  /// **'Harga acuan harus sesuai fraksi harga BEI.'**
  String get errorInvalidAlertRef;

  /// No description provided for @errorInvalidAlertExpiry.
  ///
  /// In id, this message translates to:
  /// **'Pilih masa berlaku yang tersedia.'**
  String get errorInvalidAlertExpiry;

  /// No description provided for @errorInvalidAlertNote.
  ///
  /// In id, this message translates to:
  /// **'Catatan maksimal 120 karakter.'**
  String get errorInvalidAlertNote;

  /// No description provided for @errorAlertAlreadyMet.
  ///
  /// In id, this message translates to:
  /// **'Harga sekarang sudah memenuhi kondisi alert.'**
  String get errorAlertAlreadyMet;

  /// No description provided for @errorPriceAlertLimit.
  ///
  /// In id, this message translates to:
  /// **'Batas alert aktif Anda sudah tercapai.'**
  String get errorPriceAlertLimit;

  /// No description provided for @errorPriceAlertStockLimit.
  ///
  /// In id, this message translates to:
  /// **'Batas alert aktif untuk saham ini sudah tercapai.'**
  String get errorPriceAlertStockLimit;

  /// No description provided for @errorPriceAlertStocksLimit.
  ///
  /// In id, this message translates to:
  /// **'Batas jumlah saham yang bisa dipasangi alert sudah tercapai.'**
  String get errorPriceAlertStocksLimit;

  /// No description provided for @errorPriceAlertNotFound.
  ///
  /// In id, this message translates to:
  /// **'Alert tidak ditemukan.'**
  String get errorPriceAlertNotFound;

  /// No description provided for @errorAlertAlreadyMetPrice.
  ///
  /// In id, this message translates to:
  /// **'Harga {code} sekarang {price}, kondisi alert sudah terpenuhi.'**
  String errorAlertAlreadyMetPrice(String code, String price);

  /// No description provided for @errorAlertAlreadyMetMove.
  ///
  /// In id, this message translates to:
  /// **'{code} sudah bergerak {change} hari ini, kondisi alert sudah terpenuhi.'**
  String errorAlertAlreadyMetMove(String code, String change);

  /// No description provided for @errorRiskOutdated.
  ///
  /// In id, this message translates to:
  /// **'Pernyataan risiko sudah diperbarui. Baca ulang sebelum melanjutkan.'**
  String get errorRiskOutdated;

  /// No description provided for @errorTermsOutdated.
  ///
  /// In id, this message translates to:
  /// **'Syarat & Ketentuan sudah diperbarui. Baca ulang sebelum melanjutkan.'**
  String get errorTermsOutdated;

  /// No description provided for @errorCannotSubscribe.
  ///
  /// In id, this message translates to:
  /// **'Anda belum bisa berlangganan trader ini.'**
  String get errorCannotSubscribe;

  /// No description provided for @errorSubscriptionNotFound.
  ///
  /// In id, this message translates to:
  /// **'Langganan tidak ditemukan.'**
  String get errorSubscriptionNotFound;

  /// No description provided for @errorNotEligible.
  ///
  /// In id, this message translates to:
  /// **'Anda belum memenuhi syarat untuk ini.'**
  String get errorNotEligible;

  /// No description provided for @errorAlreadyApplied.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan atau keikutsertaan Anda masih berjalan.'**
  String get errorAlreadyApplied;

  /// No description provided for @errorConfirmationRequired.
  ///
  /// In id, this message translates to:
  /// **'Perubahan ini perlu dikonfirmasi dulu.'**
  String get errorConfirmationRequired;

  /// No description provided for @errorCommentNotFound.
  ///
  /// In id, this message translates to:
  /// **'Komentar tidak ditemukan.'**
  String get errorCommentNotFound;

  /// No description provided for @notifIdeaResult.
  ///
  /// In id, this message translates to:
  /// **'Ide {code}: {status}'**
  String notifIdeaResult(String code, String status);

  /// No description provided for @notifIdeaMove.
  ///
  /// In id, this message translates to:
  /// **'Harga {change} dari harga acuan.'**
  String notifIdeaMove(String change);

  /// No description provided for @notifIdeaMoveDays.
  ///
  /// In id, this message translates to:
  /// **'Setelah {days} hari bursa, harga {change} dari harga acuan.'**
  String notifIdeaMoveDays(int days, String change);

  /// No description provided for @notifAppealSanctionLifted.
  ///
  /// In id, this message translates to:
  /// **'Sanksi Anda telah dicabut.'**
  String get notifAppealSanctionLifted;

  /// No description provided for @notifAppealContentRestored.
  ///
  /// In id, this message translates to:
  /// **'Konten Anda telah dipulihkan.'**
  String get notifAppealContentRestored;

  /// No description provided for @notifAppealUpheld.
  ///
  /// In id, this message translates to:
  /// **'Keputusan moderasi tetap berlaku.'**
  String get notifAppealUpheld;

  /// No description provided for @tradeShareCheckOther.
  ///
  /// In id, this message translates to:
  /// **'Syarat lainnya'**
  String get tradeShareCheckOther;

  /// No description provided for @supportKindOther.
  ///
  /// In id, this message translates to:
  /// **'data sensitif'**
  String get supportKindOther;

  /// No description provided for @errorTooManyLinks.
  ///
  /// In id, this message translates to:
  /// **'Terlalu banyak tautan dalam teks ini.'**
  String get errorTooManyLinks;

  /// No description provided for @errorTooManyLinksMax.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {max} tautan dalam satu teks.'**
  String errorTooManyLinksMax(int max);

  /// No description provided for @errorTooManyMentions.
  ///
  /// In id, this message translates to:
  /// **'Terlalu banyak mention dalam teks ini.'**
  String get errorTooManyMentions;

  /// No description provided for @errorTooManyMentionsMax.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {max} mention dalam satu teks.'**
  String errorTooManyMentionsMax(int max);

  /// No description provided for @errorTooManyStockTags.
  ///
  /// In id, this message translates to:
  /// **'Terlalu banyak tag saham dalam teks ini.'**
  String get errorTooManyStockTags;

  /// No description provided for @errorTooManyStockTagsMax.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {max} tag saham dalam satu teks.'**
  String errorTooManyStockTagsMax(int max);

  /// No description provided for @errorSubscriptionLimit.
  ///
  /// In id, this message translates to:
  /// **'Batas langganan trader Anda sudah tercapai.'**
  String get errorSubscriptionLimit;

  /// No description provided for @errorSubscriptionLimitMax.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {max} langganan trader.'**
  String errorSubscriptionLimitMax(int max);

  /// No description provided for @errorPriceAlertLimitMax.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {max} alert aktif.'**
  String errorPriceAlertLimitMax(int max);

  /// No description provided for @errorPriceAlertStockLimitMax.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {max} alert aktif untuk satu saham.'**
  String errorPriceAlertStockLimitMax(int max);

  /// No description provided for @errorPriceAlertStocksLimitMax.
  ///
  /// In id, this message translates to:
  /// **'Alert bisa dipasang di maksimal {max} saham.'**
  String errorPriceAlertStocksLimitMax(int max);

  /// No description provided for @errorIdeaLimitMax.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {max} ide aktif.'**
  String errorIdeaLimitMax(int max);

  /// No description provided for @errorIdeaFollowLimitMax.
  ///
  /// In id, this message translates to:
  /// **'Anda bisa mengikuti maksimal {max} ide.'**
  String errorIdeaFollowLimitMax(int max);

  /// No description provided for @errorPinLimitMax.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {max} chat bisa disematkan. Lepas sematan chat lain terlebih dahulu.'**
  String errorPinLimitMax(int max);

  /// No description provided for @errorTooManyTargetsMax.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {max} tujuan untuk sekali kirim.'**
  String errorTooManyTargetsMax(int max);

  /// No description provided for @errorQueryTooShortMin.
  ///
  /// In id, this message translates to:
  /// **'Ketik minimal {min} karakter.'**
  String errorQueryTooShortMin(int min);

  /// No description provided for @errorEditWindowExpiredMinutes.
  ///
  /// In id, this message translates to:
  /// **'Hanya bisa diedit dalam {minutes} menit setelah dikirim.'**
  String errorEditWindowExpiredMinutes(int minutes);

  /// No description provided for @errorEditWindowClosedMinutes.
  ///
  /// In id, this message translates to:
  /// **'Pesan hanya bisa diedit dalam {minutes} menit setelah dikirim.'**
  String errorEditWindowClosedMinutes(int minutes);

  /// No description provided for @errorAttachmentTooLargeMax.
  ///
  /// In id, this message translates to:
  /// **'Lampiran melebihi batas {size} untuk chat ini.'**
  String errorAttachmentTooLargeMax(String size);

  /// No description provided for @errorAttachmentTooLongMax.
  ///
  /// In id, this message translates to:
  /// **'Durasi video maksimal {seconds} detik. Kirim video yang lebih pendek.'**
  String errorAttachmentTooLongMax(int seconds);

  /// No description provided for @errorIdeaTargetAbove.
  ///
  /// In id, this message translates to:
  /// **'Untuk ide bullish, target harus di atas harga terakhir ({price}).'**
  String errorIdeaTargetAbove(String price);

  /// No description provided for @errorIdeaTargetBelow.
  ///
  /// In id, this message translates to:
  /// **'Untuk ide bearish, target harus di bawah harga terakhir ({price}).'**
  String errorIdeaTargetBelow(String price);
}

class _CommunityLocalizationsDelegate extends LocalizationsDelegate<CommunityLocalizations> {
  const _CommunityLocalizationsDelegate();

  @override
  Future<CommunityLocalizations> load(Locale locale) {
    return SynchronousFuture<CommunityLocalizations>(lookupCommunityLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_CommunityLocalizationsDelegate old) => false;
}

CommunityLocalizations lookupCommunityLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return CommunityLocalizationsEn();
    case 'id':
      return CommunityLocalizationsId();
  }

  throw FlutterError(
    'CommunityLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
