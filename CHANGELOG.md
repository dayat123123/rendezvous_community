## 2.15.2

* **Permintaan ke server kini punya batas waktu.** Bila koneksi terbuka tetapi server tidak pernah menjawab (misalnya relay tunnel yang macet), membuat post, memuat feed, trending, chat, dan panggilan data lain sebelumnya menunggu tanpa batas sehingga tombol dan loading berputar terus. Kini permintaan REST/RPC gagal setelah 30 detik dan unggahan atau unduhan Storage setelah 90 detik, dengan `CommunityException` jenis `network`, sama seperti saat internet putus. Batas waktu ini juga dipasang di atas `httpClient` milik host. Realtime tidak berubah.

## 2.15.1

* **Tidak ada lagi error `CommunityException(unauthenticated)` yang tidak tertangani saat host belum punya sesi sosial.** Badge Support Chat (`SupportUnreadCubit`) dan notifikasi lokal Support (`SupportRepository.notices`) kini mengabaikan error dari stream realtime, sama seperti daftar chat. Sebelumnya, bila token provider host belum mengembalikan token, `watchRoomActivity` dan `watchNotifications` gagal dengan `unauthenticated` dan error itu muncul sebagai Unhandled Exception di aplikasi. Jumlah belum dibaca tetap dimuat ulang seperti biasa saat sesi sudah ada.

## 2.15.0

* **Foto dan gambar tetap tampil saat alamat server berubah.** Server menyimpan foto profil, foto grup, akun resmi, gambar banner/popup/notifikasi, dan gambar FAQ sebagai URL lengkap sesuai alamat saat diunggah. Bila aplikasi kemudian memakai alamat lain (domain baru, tunnel seperti Tailscale Funnel, atau kembali ke `http://192.168.0.235:8000`), gambar tersebut tidak termuat. Kini asal URL storage (`/storage/v1/object/...`, `/storage/v1/render/image/...`, `/media/v1/object/...`) diganti dengan `supabaseUrl` dari `initialize` saat dimuat. URL situs luar tidak diubah. Data di server tidak perlu diubah.
  * `CommunityImageLoader` menerima `storageBase` dan punya `resolveUrl(url)`; `initialize` mengisinya dari `supabaseUrl`.
  * Baru: `RendezvousCommunity.instance.resolveMediaUrl(url)` untuk UI host yang menampilkan sendiri `avatarUrl` atau URL storage lain.
  * Cache gambar memakai kunci tanpa host (`storage:<bucket>/<path>`), jadi gambar yang sudah tersimpan tetap terpakai setelah pindah alamat.

## 2.14.1

* **Label tombol bagikan post lebih umum.** `shareToChat` kini "Bagikan" / "Share" (sebelumnya "Kirim ke chat" / "Send to chat"), karena dialognya juga untuk mengirim ke orang, grup, room saham atau indeks, mengutip, dan menyalin link. Nama key tidak berubah.

## 2.14.0

* **Unduh data saya diproses di latar belakang.** Butuh server migrasi `0236`. `exportMyData()` kini meminta ekspor lewat `request_data_export`, menunggu dengan memeriksa `data_export_status` tiap 2 detik (paling lama 2 menit, diatur lewat `exportPollInterval` dan `exportWait` di `AccountRepositoryImpl`), lalu mengambil hasilnya lewat `download_data_export`. Pemanggil tidak perlu diubah.
  * Bila server belum selesai dalam waktu tunggu, `exportMyData()` melempar `CommunityException` jenis `unavailable` dengan kode `export_pending`. `CommunityAccountSettings` menampilkan pesan bahwa data sedang disiapkan dan nasabah akan mendapat notifikasi push `data_export` (data `export_id`) saat siap. Mengetuk Unduh data saya lagi memakai ekspor yang sama, tanpa menambah hitungan batas harian.
  * Ekspor yang gagal di server melempar kode `export_failed`.
  * Server lama tanpa `request_data_export` (`PGRST202`) tetap memakai `export_my_data` seperti sebelumnya.

## 2.13.2

* **Halaman Informasi mengikuti bahasa aplikasi.** Info yang dibuka dari daftar notifikasi kini memakai judul dan isi sesuai bahasa aktif (`title_en`/`body_en` atau peta bahasa), sama seperti yang tampil di daftar. Sebelumnya selalu memakai `title`/`body` mentah sehingga tampil bahasa Indonesia meski aplikasi berbahasa Inggris.

## 2.13.1

* **Perbaikan `watchMany` dan `unwatchMany`.** Bila dipanggil lewat tipe `StockRepository` (misalnya `RendezvousCommunity.instance.stocks`), extension memanggil dirinya sendiri sampai stack overflow sehingga request tidak pernah terkirim. Kini diteruskan ke implementasi batch dengan benar.

## 2.13.0

* **Pantau banyak saham sekaligus.** `StockRepository.watchMany(codes)` dan `unwatchMany(codes)` (extension, jadi implementasi `StockRepository` milik host tidak perlu diubah) merapikan kode (trim, huruf besar, buang duplikat dan format tidak valid), lalu menulis ke `stock_watchers` per 100 kode dalam satu request. Saham yang sudah dipantau diabaikan. Bila satu kode ditolak server (`23514`), batch itu diulang per kode dan kode yang tidak dikenal dilewati. `stockWatchCodes(codes)` tersedia untuk merapikan kode dengan aturan yang sama.
* **Pengaturan pantau otomatis saham watchlist** lewat `RendezvousCommunity.instance.stockWatchSettings`: `watchlistAutoWatch()` (default `false`, `null` bila server belum punya migrasi `0229`) dan `setWatchlistAutoWatch(enabled)`.

## 2.12.0

* Widget baru `CommunitySelectedChip` untuk item yang sudah dipilih: bentuk pil setinggi 26, avatar opsional di kiri (`avatarRadius` 9), label, dan tombol hapus ×. Warnanya dari token seleksi `CommunityStyle` (`selectionFill`, `selectionSide`, `selectionLabel`), jadi mengikuti host. Dipakai di pemilih kartu saham/index chat, dialog grup baru bawaan, dan filter saham halaman Alert harga, menggantikan `InputChip`.

## 2.11.0

* **Pesan batas menampilkan angkanya** bila server (migrasi `0227`) mengirim `details` JSON: `price_alert_limit`, `price_alert_stock_limit`, `price_alert_stocks_limit`, `idea_limit`, `idea_follow_limit`, `pin_limit`, `too_many_targets`, `subscription_limit`, `too_many_links`, `too_many_mentions`, `too_many_stock_tags` (`max`), `query_too_short` (`min`), `edit_window_expired` dan `edit_window_closed` (`minutes`), `attachment_too_large` (`max_bytes`), `attachment_too_long` (`max_seconds`). `invalid_idea_levels` dengan `direction` dan `last_price` menjelaskan target harus di atas atau di bawah harga terakhir. Tanpa angka, teks lama tetap dipakai. Kode `too_many_links`, `too_many_mentions`, `too_many_stock_tags`, dan `subscription_limit` kini punya teks sendiri.
* **Pratinjau chat mengikuti bahasa aplikasi** bila server (migrasi `0228`) mengirim `last_message_kind` dan `last_message_payload`. `ChatRoom`, `RoomPreview`, dan `MessageRequest` punya `lastMessageKind` (dan `lastMessagePayload` untuk room). Fungsi `roomPreviewText` menampilkan lampiran dan pesan terhapus dengan teks library, event grup dari payload-nya (`groupEventPayloadText`, `GroupEvent.fromPayload`), dan pesan sistem support dari `texts` sesuai bahasa. Pesan teks dan server lama tetap memakai pratinjau apa adanya. Awalan "Anda:" tidak ditambahkan ke event grup dan pesan sistem.

## 2.10.0

* **Konten server mengikuti bahasa aplikasi.** Butuh server migrasi `0225` dan `0226`. Tanpa bahasa yang diatur, permintaan ke server sama seperti sebelumnya.
  * `RendezvousCommunity.create(language: ...)` dan `RendezvousCommunity.instance.setLanguage(code)` mengatur bahasa (`CommunityLanguage`: `en`, `en-US`, `en_GB` menjadi `en`; selain itu `id`). Mengganti bahasa langsung memuat ulang config klien.
  * `p_language` dikirim ke `get_client_config` (judul, isi, dan tombol banner), `get_app_notice`, `get_legal_documents`, dan `get_pinned_posts`.
  * Notifikasi pengumuman memakai `title_en` dan `body_en` untuk pembaca bahasa Inggris bila ada (`AppNotification.localizedTitle` dan `localizedBody`).
  * Kartu riset (`PostInfoCard.documentEn`, `documentFor(languageCode)`) menampilkan `document_en` untuk pembaca bahasa Inggris bila ada, termasuk di `CommunityInfoCard` dan `infoCardBadge`.

## 2.9.2

* **Teks dari server tidak lagi tampil dalam bahasa yang salah.**
  * `alert_already_met` kini selalu memakai teks library sesuai bahasa aplikasi. Bila server (migrasi `0224`) mengirim `details` berupa JSON `{"stock_code","price"}` atau `{"stock_code","change_pct"}`, kode saham dan harga atau persennya ikut ditampilkan dengan format angka bahasa aplikasi. Kalimat lama dari server diabaikan. Helper baru `errorDetails(String?)` membaca JSON di `details`.
  * Kode galat yang sebelumnya jatuh ke teks umum kini punya teks sendiri: `risk_outdated`, `terms_outdated`, `cannot_subscribe`, `subscription_not_found`, `not_eligible`, `already_applied`, `confirmation_required`, `comment_not_found`.
  * Notifikasi ide dibangun dari kodenya (`stock_code`, `status`, `void_reason`, `change_pct`, dan `days_used` bila ada) lewat `notificationIdeaTitle` dan `notificationIdeaBody`. Notifikasi banding memakai `notificationAppealBody` dari `status` dan `target_type`. Teks server hanya dipakai bila kodenya tidak ada.
  * Judul dan isi pengumuman, aktivitas trade, dan berbagi trade kini membaca `{id,en}` sesuai bahasa aplikasi (`localizedTitle` dan `localizedBody`), tidak hanya string.
  * Syarat Berbagi Trade dan jenis data sensitif support yang belum dikenal kini tampil sebagai "Syarat lainnya" dan "data sensitif", bukan kode mentah.
* Format angka dan jam mengikuti bahasa aplikasi: ukuran file (`documentSize`, `attachmentLimitLabel` menerima `locale:`), persen pertumbuhan trending (`formatGrowth(locale:)`), dan jam tenang notifikasi. Tanpa `locale` hasilnya sama seperti sebelumnya.
* Label filter berkas di dialog pilih gambar (foto grup, avatar, gambar postingan) kini memakai teks terjemahan.

## 2.9.1

* Token baru `CommunityStyle.selectedBorderColor` dan `selectedLabelColor` (bawaan `accent`). `selectionSide` dan `selectionLabel` memakainya, jadi host bisa membuat keadaan terpilih netral (misalnya abu) tanpa warna aksen. Border chip jumlah reaksi pesan kini juga lewat `selectionSide`.

## 2.9.0

* **Token seleksi di `CommunityStyle`.** Semua keadaan terpilih bawaan kini mengambil warna dari satu tempat, jadi host cukup mengatur sekali.
  * Token baru: `selectedFill` (latar terpilih, bawaan `accentMuted`), `selectedWeight` (tebal label terpilih, bawaan `w600`), dan `menuSelectedFill` (latar item menu dan baris daftar terpilih, bawaan tidak ada). Helper `selectionFill`, `selectionSide` (border `accent` penuh), dan `selectionLabel(base)`.
  * Dipakai oleh `CommunityTag`, chip alasan rating support, pilihan form intake support, chip masalah support tamu, chip durasi moderasi room, tab dan chip Trending, segmen sentimen saham, picker reaksi feed dan chat, chip jumlah reaksi pesan, pill like komentar, `CommunityActionPill` aktif, item `communityMenuItem` yang `checked` (termasuk pilihan durasi polling), sorotan saran mention/cashtag, dan room terpilih di daftar chat.
  * Perubahan tampilan kecil: border terpilih yang sebelumnya transparan 35 sampai 50% kini memakai `accent` penuh, label terpilih memakai `selectedWeight`, dan chip alasan rating tidak lagi menampilkan tanda centang. Tombol vote "Ya/Tidak" artikel bantuan yang terpilih kini memakai gaya seleksi (latar, border, dan label `accent`), bukan tombol isi penuh.

## 2.8.0

* **Alert harga ala Stockbit.** Butuh server migrasi `0223`. Selama `price_alert_config().enabled` mati, tidak ada yang tampil, jadi host tidak perlu mengubah apa pun.
  * Halaman saham (`CommunityStockFeed`) menampilkan tombol lonceng "Pasang alert" (`CommunityIcons.priceAlert`, bawaan `Icons.notifications_active_outlined`) yang membuka form lewat `showCommunitySheet` (dialog kecuali di jendela HP). `CommunityStockHeaderDetails` punya `alertLabel` dan `onSetAlert` (null bila fitur mati atau saham tidak dikenal) untuk host yang menggambar header sendiri.
  * Form (`PriceAlertForm`, `showPriceAlertSheet`) menampilkan harga terakhir dan perubahan hari ini dari `price_alert_quote` (label "Harga penutupan" bila datanya harian), empat jenis kondisi (Harga naik ke, Harga turun ke, Perubahan harian, Dari harga acuan), validasi yang sama dengan server (fraksi harga BEI, persen 0,5 sampai 100 dengan satu desimal, catatan 120 karakter), pilihan masa berlaku dari server dengan bawaan terpilih, dan "x dari y alert aktif". Tombol simpan mati dengan penjelasan saat kuota penuh atau saham dikecualikan. Harga acuan diisi harga sekarang dan bisa diubah, misalnya harga beli.
  * Halaman "Alert harga" (`CommunityPriceAlertsPage`, `CommunityPriceAlertList`, `CommunityNavigator.openPriceAlerts(context, stockCode: ...)`) berisi tab Aktif dan Riwayat dengan paginasi `next_cursor`, kondisi yang mudah dibaca ("Harga ≥ 10.500", "Naik/turun 5% hari ini", "±10% dari acuan 9.000"), harga sekarang, "+4,2% sejak acuan", masa berlaku, status (Aktif, Terpicu, Kedaluwarsa, Dibatalkan beserta alasan aksi korporasi), detail saat terpicu, serta aksi Edit, "Aktifkan lagi", dan Hapus dengan konfirmasi. Bila dibuka dari saham, daftar disaring ke saham itu dan filter bisa dihapus.
  * Domain dan data diekspor untuk host yang membangun layar sendiri: `PriceAlert`, `PriceAlertDraft`, `PriceAlertConfig`, `PriceAlertQuote`, enum jenis/arah/status, `PriceAlertRepository`, `CommunityPriceAlerts` (cache config, lewat `context.communityPriceAlerts` atau `RendezvousCommunity.instance.priceAlerts`), `PriceAlertFormCubit`, `PriceAlertsCubit`, `PriceAlertTile`, dan ekstensi teks `PriceAlertTexts`.
  * Notifikasi jenis baru `NotificationType.priceAlert` (`price_alert`). Judul dan isi diambil dari `title`/`body` server sesuai bahasa aplikasi (cadangan bahasa Indonesia); ketuk notifikasi atau push membuka halaman saham. Preferensinya tetap `olt.market`.
  * Kode galat server dipetakan ke teks yang jelas; untuk `alert_already_met` pesan server ditampilkan apa adanya karena memuat harga sekarang.

## 2.7.0

* `CommunityConfirmDetails.destructive` baru (bawaan `false`) memberi tahu host apakah aksi yang dikonfirmasi bersifat merusak, misalnya hapus, keluar grup, blokir, atau berhenti berlangganan, sehingga host bisa mewarnai tombol konfirmasi merah. `confirmCommunityAction` menerima `destructive:` (bawaan `true`, sesuai label bawaan "Hapus"). Konfirmasi yang tidak merusak kini mengirim `false`: jadikan pemilik grup, buka blokir, konfirmasi cakupan Berbagi Trade, dan ajukan komplain support.

## 2.6.0

* **Kartu Jejak ide bisa digambar host.** `CommunityFeedBuilders(ideaCard: ...)` menerima `CommunityIdeaCardDetails` (`postId`, `idea`, `busy`, `onToggleFollow`, `onClose`). `PostIdeaCard` tetap mengurus pemanggilan server, konfirmasi tutup ide, dan pembaruan status. Host cukup menggambar kartunya. Tanpa builder, tampilan bawaan tidak berubah.

## 2.5.1

* Judul S&K Berbagi Trade dan Pernyataan Risiko kini mengikuti bahasa aplikasi (`tradeShareTerms`, `tradeRiskTitle`), bukan judul dokumen dari server yang hanya satu bahasa. `showTradeShareDocument` menerima `title:` opsional, dan `CommunityTradeDocumentDetails.title` berisi judul tersebut. Isi dokumen tetap seperti yang diterbitkan.

## 2.5.0

* Pengajuan Berbagi Trade baru kini dimulai dengan "Tampilkan harga" dan "Tampilkan lot" mati (`TradeShareDraft.from` untuk status yang bisa mengajukan). Trader sendiri yang memilih membagikannya. Pengaturan trader yang sudah aktif tetap memakai nilai dari server.

## 2.4.0

* **Tab Stream Ide.** Isi filter `idea` (`FeedFilterContent.idea`) dikenali: tab dari server dengan `content: 'idea'` (kunci `ideas`, butuh server migrasi `0222`) hanya memuat postingan yang punya jejak ide. Postingan ide baru dari pengguna lain menambah hitungan "postingan baru" hanya bila memang membawa ide (dicek lewat `getPost`), dan postingan ide sendiri langsung masuk ke tab. Ikon server `lightbulb` dipetakan ke `Icons.lightbulb_outline` di `CommunityFeedFilters.icon`. Server menyembunyikan tab ini selama fitur Jejak ide mati, jadi host tidak perlu mengubah apa pun.

## 2.3.0

* `CommunityTradeShareProfileBar(builder: ...)` baru. Builder dipanggil dengan `CommunityTradeProfileBarDetails` saat trader bisa dilanggan, dan `null` saat fitur tidak terpasang, mati, sedang dimuat, atau tidak berlaku untuk profil ini. Host bisa memakai satu status trade untuk menata seluruh area profil, misalnya ikon "Membagikan trade" di samping nama dan tombol lonceng di baris tombol. Tanpa `builder`, perilaku sama seperti sebelumnya.

## 2.2.1

* Teks bahasa Inggris jeda Berbagi Trade kini memakai bentuk tunggal untuk 1 menit ("1 minute", bukan "1 minutes") di `tradeShareDelayHint` dan `tradeShareHintActive`. Teks Indonesia tidak berubah.

## 2.2.0

* **Filter notifikasi bisa digambar host.** `CommunityNotificationBuilders(filter: ...)` menerima `CommunityNotificationFilterDetails` berisi pilihan (`CommunityNotificationFilterOption`: `value`, `label`, `unread`, `selected`, `icon`), pilihan aktif (`CommunityNotificationFilter.all`/`trade`), dan `onSelected`. Tanpa builder, tampilan bawaan tetap `ChoiceChip` "Semua / Trade" seperti sebelumnya.

## 2.1.0

* **Menu popup seragam.** Semua menu dan pilihan di library kini memakai `CommunityPopupMenuButton` dan `communityMenuItem` (yang kini mengembalikan `CommunityPopupMenuItem`), termasuk menu pesan, header chat, post, komentar, profil, grup, viewer gambar, dan support. `DropdownButton` durasi polling dan jeda Berbagi Trade diganti `CommunitySelectMenu` baru. `CommunityStyle` punya `menuAnimation` (animasi buka/tutup menu) dan `menuItemRadius` (sudut item, bawaan 0), jadi app host cukup mengatur gaya menu di satu tempat. Test `menu_rules_test` menolak `PopupMenuButton`/`DropdownButton` mentah di `lib/`.
* **Rute Berbagi Trade bisa diambil alih host.** `CommunityTradeShareBuilders(routes: CommunityTradeShareRoutes(...))` dengan `settings`, `subscriptions`, `subscribers`, `activityFeed`, `activity`, dan `document`. `openCommunityTrade*` (dipakai juga oleh notifikasi dan push) serta dialog S&K/Pernyataan Risiko memakai rute host bila diisi, misalnya untuk membuka popup app alih-alih halaman penuh.
* Cubit Berbagi Trade (`TradeShareSettingsCubit`, `TradeSubscriptionsCubit`, `TradeSubscribersCubit`, `TradeActivityFeedCubit`, `TradeActivityDetailCubit`, `TradeListState`, `TradeShareDraft`), ekstensi teks `TradeShareTexts`, dan `tradeDelayOptions` kini diekspor supaya host bisa membangun layar sendiri dengan logika yang sama.
* Uji widget yang mencari `PopupMenuItem<T>` perlu diganti ke `CommunityPopupMenuItem<T>`.

## 2.0.1

* `notificationTypeLabel` dan `notificationTypeDescription` kini diekspor, sehingga app host yang membangun layar pengaturan notifikasi sendiri memakai label yang sama dengan library, termasuk jenis baru seperti `quote`, `idea`, `trade_activity`, dan `trade_share`.

## 2.0.0

**Breaking.** Library kini netral terhadap app host, sehingga app selain OLT bisa memakainya. Tidak butuh migrasi server; id preferensi notifikasi server (`olt.trade`, `olt.funds`, `olt.market`, `olt.info`, `olt.promo`) tidak berubah.

* **`CommunityHost` baru** (`name` bawaan `'OLT'`, `source` bawaan `'olt'`, `linkSchemes` bawaan kosong), dipasang lewat `RendezvousCommunity.initialize(host: ...)` / `create(host: ...)` dan dibaca lewat `RendezvousCommunity.instance.host`, `CommunityHost.current` (tanpa context), atau `context.communityHost` / `CommunityHostScope.of(context)`. Di tes cukup bungkus dengan `CommunityHostScope(host: ...)` tanpa `initialize`.
* **Skema tautan berbagi bisa dibatasi.** Bila `linkSchemes` diisi (mis. `{'rendezvous-olt'}`), hanya skema itu (tanpa membedakan huruf besar/kecil) yang dianggap tautan post/profil `<skema>://p/<kode>` dan `<skema>://u/<handle>`; `otherapp://p/...` tidak lagi dibuka `openCommunityPostLink`/`openCommunityShareLink`. Kosong = semua skema app diterima seperti 1.x. `http`/`https` tidak berubah. `communityPostLinkCode` dan `communityProfileLinkHandle` menerima `host:` opsional.
* **Push dan notifikasi host mengikuti `CommunityHost.source`**: `source == host.source` atau `kind` berawalan `'${host.source}.'`. `isHostPush`, `isHostNotificationType`, dan `NotificationTypePreference` menerima host lewat parameter `host:` / `isFromHost(host)`; `AppNotification.isFromHost(host)` juga baru.
* **Teks UI memakai `CommunityHost.name`** alih-alih "OLT" tetap: bagian "Notifikasi {host}", "Informasi lain dari {host}", pesan penting di jam tenang, sesi berakhir, peringatan data sensitif di chat CS, dialog hapus akun, serta petunjuk rekening di Berbagi Trade. `CommunityLocalizations.errorMessage`, `tradeCheckHint`, dan `tradeBlockedReason` menerima `host:` opsional.
* Nama channel Realtime untuk perubahan tabel kini `community-<tabel>-<n>` (sebelumnya `olt-<tabel>-<n>`); hanya nama di sisi klien, tidak memengaruhi server.

Migrasi nama (tanpa alias lama):

| Lama | Baru |
|---|---|
| `CommunityOltNotificationTapCallback` | `CommunityHostNotificationTapCallback` |
| `initialize(onOltNotificationTap:)`, `create(onOltNotificationTap:)`, `CommunityCallbacks.onOltNotificationTap` | `onHostNotificationTap` |
| `isOltPush(data)` | `isHostPush(data, {host})` |
| `AppNotification.isOlt` / `oltKind` / `oltCategory` | `isHost` / `hostKind` / `hostCategory` |
| `isOltNotificationType(type)` | `isHostNotificationType(type, {host})` |
| `NotificationTypePreference.isOlt` | `isHost` |
| `notificationOltInfoType` | `notificationHostInfoType` (nilai tetap `'olt.info'`) |
| `CommunityNotificationDetails.isOlt`, `CommunityNotificationIconDetails.isOlt`, `CommunityNotificationTypeDetails.isOlt` | `isHost` (plus field `host` opsional) |
| l10n `notifTypeOltInfo` | `notifTypeHostInfo` |
| l10n `notifTypeOltInfoHint` | `notifTypeHostInfoHint(String host)` |
| l10n `notifSectionOlt` | `notifSectionHost(String host)` |
| l10n `notifOltImportantHint` | `notifHostImportantHint(String host)` |
| l10n `errorUnauthenticated`, `accountDeleteTrading`, `tradeShareCheckAccountHint`, `tradeBlockedNoAccount` | sekarang fungsi `(String host)` |
| l10n `supportSensitiveWarning(String kinds)` | `supportSensitiveWarning(String kinds, String host)` |

## 1.71.0

* **Jejak ide tidak ditawarkan di Stream indeks.** Composer yang dibuka dengan `initialStock` berupa indeks (mis. `COMPOSITE`/`IHSG`) tidak menampilkan tombol Ide dan mengabaikan `CommunityComposerAction.idea`. Parameter baru `allowIdea` di `showCommunityComposer` dan `CommunityComposePost` untuk mematikannya dari host.
* **Saham ide sejalan dengan tulisan.** Bila tulisan menyebut saham lain (mis. `$BBCA`) tetapi tidak menyebut saham ide (`$BBRI`), editor menampilkan peringatan dan chip "Dari tulisan" untuk memilih saham yang sama, dan posting ditolak dengan pesan jelas (`idea_stock_mismatch`). `$KODE` hanya ditambahkan otomatis bila tulisan belum menyebut saham. Isi awal ide memakai saham pertama di tulisan, juga saat composer dibuka dari halaman saham.
* **Saran saham di editor ide seragam** dengan saran `$` di kolom tulisan: memakai slot `CommunitySharedBuilders.composerSuggestion`, wadah, dan tinggi maksimal yang sama.
* API baru: `ComposeState.bodyStocks` / `ideaStockMismatch`, `ComposeCubit.seedStocks`, `CommunityIdeaEditorDetails.mentionedStocks` / `mentionedLabel` / `mismatchWarning` / `otherMentioned`, parameter `IdeaEditor.mentionedStocks`.

## 1.70.0

* **Jejak ide: editor lebih ringkas dan bisa diganti host.**
  * Pilihan arah di editor ide dihapus. Selama ide aktif, baris Sentimen composer hanya menampilkan Bullish dan Bearish, dan pilihannya menjadi arah ide. Sentimen yang sudah dipilih sebelum membuka ide ikut menjadi arah awalnya.
  * Kolom kode saham kini punya ikon cari dan hint. Target dan harga batas berdampingan.
  * Slot baru `CommunityFeedBuilders.ideaEditor` dengan `CommunityIdeaEditorDetails`, plus widget `IdeaStockSuggestions` untuk daftar saran saham.
  * `CommunityComposerAction.idea` membuka composer langsung dengan editor ide. `CommunityIdeas` (`maybeOf(context)`, `available`, `config`) memberi tahu kapan tombol ide boleh ditampilkan di luar composer.
  * `CommunityComposeSentimentDetails.locked` tidak lagi dipakai composer bawaan.

## 1.69.2

* **Gambar yang ditahan server.** Untuk server `0220` (sinyal gambar) dan gambar NSFW yang ditahan: storage menjawab 400/403/404 bagi selain pengunggah.
  * Kartu post, pesan chat, penampil gambar, dan thumbnail menampilkan placeholder netral "Gambar tidak tersedia" (ikon saja bila ruangnya kecil).
  * Loader mengingat penolakan 400/403/404 selama 5 menit, jadi rebuild atau perubahan ukuran tidak memuat ulang gambar yang sama terus-menerus. 401 tidak diingat. Ingatan ini dihapus saat logout (`evictMemory`).
  * Gambar storage yang `Last-Modified`-nya kurang dari 10 menit tidak disimpan ke cache disk, supaya salinan gambar yang kemudian ditahan tidak tersangkut di cache. Gambar tetap tampil dari memori selama sesi itu.
  * Parameter baru `CommunityImageLoader(deniedFor:, freshFor:, clock:)`.

## 1.69.1

* **Jejak ide hanya untuk saham.** Pencarian kode di editor ide kini menampilkan saran dari `stockSearch` tanpa indeks: hasil bertipe indeks dan kode yang ada di daftar indeks server (termasuk alias seperti `IHSG`/`COMPOSITE`) dibuang. Isi otomatis dari `$KODE` di postingan melewati indeks, dan kode indeks yang diketik manual ditandai "Jejak ide hanya untuk saham, bukan indeks." serta tidak dikirim.

## 1.69.0

* **Jejak ide.** Butuh server `0218`. Mati sampai Super Admin menyalakannya di Hub.
  * Tombol **Ide** di composer (hanya bila `can_create`): kode saham, arah, jangka, target dan harga batas opsional dengan validasi fraksi harga BEI. Tidak bisa digabung polling, sentimen mengikuti arah ide, dan `$KODE` ditambahkan otomatis bila belum disebut.
  * Kartu **Jejak ide** di postingan: status, level harga, harga acuan, perkembangan, hasil atau alasan tidak dinilai, dengan label "Catatan pengguna, bukan rekomendasi investasi". Tanpa skor akurasi atau peringkat.
  * **Ikuti ide** untuk pembaca. Penulis melihat jumlah pengikut dan bisa **Tutup ide**.
  * Notifikasi baru `NotificationType.idea` dan jenis **Jejak ide** di pengaturan notifikasi.
  * API baru: `PostIdea`, `IdeaStatus`, `IdeaDirection`, `IdeaDraft`, `IdeaConfig`, `IdeaRepository` (diimplementasikan `FeedRepositoryImpl`), `Post.idea`, `idxTickSize`, `isIdxPrice`, `PostIdeaCard`, field ide di `CommunityComposeDetails`, dan `CommunityComposeSentimentDetails.locked`. Kode error ide punya teks sendiri.

## 1.68.0

* **Tautan profil.** Butuh server `0217` + `share-link` 0.1.7. Memakai flag `post_links` yang sama dengan tautan post.
  * Menu ⋮ di halaman profil (sendiri, orang lain, akun resmi) mendapat **Salin tautan profil** dan, di Android/iOS/macOS, **Bagikan profil**. Tidak muncul untuk profil yang diblokir.
  * Fungsi baru `openCommunityShareLink(context, uri)` menangani tautan masuk `/p/<kode>` dan `/u/<handle>` sekaligus. `openCommunityProfileLink` khusus `/u/<handle>`. Profil yang tidak tersedia menampilkan pesan.
  * Tautan profil yang diklik di dalam app langsung membuka profil tanpa dialog tautan luar.
  * API baru: `ProfileLink`, `ProfileLinkRepository` (diimplementasikan `ChatExtrasRepositoryImpl`), `communityProfileLinkHandle(uri)`, `communityProfileLinks(context)`, `CommunityProfileDetails.onCopyLink` / `onShareLink`. Kode error `profile_not_found` punya teks sendiri.
  * Android perlu `pathPrefix="/u/"` dan host `u` di intent-filter; lihat `doc/integration.md`.

## 1.67.0

* **Kutip post.** Butuh server `0214`.
  * Tombol **Kutip** di bar aksi post, dengan jumlah kutipan. Menu ⋮ juga punya **Kutip** dan **Lihat N kutipan**. Tombol hanya muncul bila server mengirim `can_quote` (mengikuti kontrol komentar pemilik post) dan repository mengimplementasikan `QuoteRepository`.
  * Composer kutipan menampilkan kartu post yang dikutip. Polling dimatikan dan draf tidak disimpan untuk kutipan.
  * Post yang mengutip menampilkan kartu kutipan yang bisa diketuk untuk membuka post asli. Post asli yang dihapus, disembunyikan, atau diblokir tampil sebagai "Postingan ini tidak tersedia."
  * Halaman daftar kutipan (`showCommunityPostQuotes`, `CommunityPostQuotes`).
  * Notifikasi baru `NotificationType.quote` dan jenis **Kutipan** di pengaturan notifikasi.
  * API baru: `QuotedPost`, `QuoteRepository` (diimplementasikan `FeedRepositoryImpl`), `Post.quotedPost` / `quoteCount` / `canQuote`, parameter `quoted:` di `showCommunityComposer` dan `CommunityComposePost`, `QuotedPostCard`, slot `CommunityFeedBuilders.quotedPost`, callback `CommunityPostDetails.onQuote` / `onShowQuotes` / `onOpenQuoted`.
  * Kode error `quoted_post_not_found` dan `quote_not_allowed` punya teks sendiri.

## 1.66.0

* **Tautan berbagi post.** Butuh server `0207` + layanan `share-link`, diaktifkan Super Admin di Hub (Pengaturan → Tautan berbagi). Bila aktif, flag baru `post_links` (`CommunityFlags.postLinks`) menyala.
  * Sheet bagikan post kini berisi **Salin tautan** dan, di Android/iOS/macOS, **Bagikan ke aplikasi lain** (share sheet sistem). Bila *Kirim ke chat* mati tetapi tautan aktif, tombol bagikan tetap muncul dengan sheet ringkas berisi dua aksi itu.
  * Fungsi baru `openCommunityPostLink(context, uri)` untuk tautan masuk dari OS (`https://<domain>/p/<kode>` dan `<skema>://p/<kode>`). Mengembalikan `false` bila bukan tautan post. Post yang tidak tersedia menampilkan pesan, bukan halaman kosong.
  * Tautan post yang diklik di dalam app (teks, chat, kartu pratinjau link) langsung membuka post tanpa dialog tautan luar. Tautan `/p/...` dari situs lain tetap lewat dialog.
  * API baru: `PostLink`, `PostLinkRepository` (diimplementasikan `ChatExtrasRepositoryImpl`), `communityPostLinkCode(uri)`, `communityPostLinks(context)`. Kode error `share_links_disabled` punya teks sendiri.
  * Pengaturan Android/iOS/Windows (App Links, Universal Links, registrasi skema `olt`, satu instance) ada di `doc/integration.md`.

## 1.65.0

* **Klik notifikasi kini membuka tujuan yang paling tepat.** Berlaku untuk daftar notifikasi dan push.
  * Balasan ke komentar saya, komentar di post saya, like di komentar saya, dan mention di komentar kini membuka thread komentar itu (`openPost(..., rootCommentId:)`, diteruskan ke `onThreadTap` bila diisi). Sebelumnya hanya membuka post dari atas.
  * Beberapa komentar yang digabung di post saya tetap membuka post-nya.
  * "X membuat N postingan baru" (lebih dari satu post) kini membuka profil X, bukan hanya post terakhir.
  * Beberapa follower baru yang digabung kini membuka daftar follower saya. Satu follower tetap membuka profilnya.
  * Fungsi baru `notificationCommentRoot(type, payload, {eventCount})` dan getter `AppNotification.commentRoot`.

## 1.64.0

* **Notifikasi "Ringkasan pantauan" kini membuka postingannya.** Klik notifikasi digest (di daftar notifikasi maupun dari push) membuka halaman feed berisi postingan tentang saham-saham di digest itu, dengan judul "Ringkasan pantauan". Sebelumnya klik memanggil `onStockTap` untuk saham teratas, sehingga di app hanya mengganti saham yang dipilih.
  * Method baru `CommunityNavigator.openStocks(context, codes, {title})` membuka `CommunityFeedList` dengan `FeedScope.stocks(codes)` di navigator terdekat. Kode saham dinormalisasi ke huruf besar.
  * Digest tanpa daftar saham tidak membuka apa-apa.

## 1.63.1

* **Tab yang tidak dipilih tidak lagi lebih besar.** Tab di sheet Reaksi dan daftar Follower/Following kini memakai `unselectedLabelStyle` sendiri: ukuran huruf sama dengan tab aktif, hanya lebih tipis (aktif w700, tidak aktif w500). Sebelumnya tab tidak aktif ikut `TabBarTheme.unselectedLabelStyle` dari app sehingga hurufnya lebih besar.

## 1.63.0

* **Badge kartu riset mengikuti bahasa app.** Kartu dengan `source: "research"` kini selalu menampilkan label terjemahan `infoCardAutoSummary` ("Ringkasan otomatis" / "Auto summary"), bukan teks `badge` dari server. Kartu manual tetap menampilkan `badge` persis seperti yang ditulis staf.
  * Extension baru `CommunityInfoCardText.infoCardBadge(PostInfoCard)` pada `CommunityLocalizations` (diekspor), supaya builder slot `infoCard` di app memakai label yang sama.

## 1.62.0

* **Dokumen di post kini tampil seperti lampiran Help Center.** Tiap dokumen punya ikon tipe dalam kotak 40px berlatar `pill`, garis tepi `divider`, nama tebal (maksimal 2 baris), label tipe dan ukuran, serta ikon buka. Dokumen di chat tetap memakai tampilan ringkas.
  * Widget publik baru `CommunityFileTile` (`name`, `meta`, `semanticLabel`, `icon`, `preview`, `opening`, `onOpen`). Dipakai bersama oleh lampiran Help Center dan dokumen post, jadi tampilan keduanya selalu sama.
  * `DocumentAttachments` dapat parameter `card` (default `false`). `CommunityPostFiles` memakai `card: true`.
  * `CommunityDocumentDetails.card` memberi tahu builder slot `document` varian mana yang sedang dirender.
* Perbaikan kecil: tipe `List` eksplisit di parser kartu info (lint `strict_raw_type`).

## 1.61.0

* **Lampiran dokumen di post** (butuh migrasi server 0200). Post resmi bisa membawa maksimal 5 dokumen (PDF, XLSX, CSV, DOCX, PPTX) sebagai elemen `{"type": "file", "file": {bucket, path, name, mime, size}}`.
  * Field baru `Post.files` (`List<Attachment>`), terpisah dari `Post.attachments`, sehingga dokumen tidak pernah dianggap gambar. Elemen tanpa `path` dilewati, field lain diabaikan, dan maksimal 5 dokumen dipakai.
  * Widget `CommunityPostFiles` menampilkan dokumen di bawah isi atau kartu info, baik di feed maupun di detail post. Isinya ikon tipe, nama, label tipe, dan ukuran, memakai `DocumentAttachments` yang sama dengan dokumen chat CS. Tap membuka dokumen lewat signed URL dari bucket dokumen itu (`post-files`).
  * Slot builder baru `CommunityFeedBuilders.postFiles` (`CommunityPostDetails`) untuk mengganti tampilan seluruh daftar. Tampilan tiap dokumen tetap bisa diganti lewat slot `document`.

## 1.60.0

* **Kartu post jadi generik (`type: "card"`)** mengikuti format final migrasi server 0199, sebelum 0199 dirilis. Satu tipe kartu kini melayani dua sumber: `source: "research"` (layanan research, dengan `research_id` dan `kind`) dan `source: "manual"` (dibuat staf di Hub, badge boleh kosong). Format `document` tidak berubah. Lampiran `type: "research"` dari 1.59.0 tidak lagi dibaca, dan memang belum pernah dipakai di server mana pun.
* Nama diganti (**breaking** terhadap 1.59.0):
  * `Post.research` → `Post.card`;
  * `PostResearch` → `PostInfoCard`, dengan field baru `source` (`InfoCardSource`), sedangkan `researchId` dan `kind` kini opsional;
  * `ResearchDocument`/`ResearchBlock`/`ResearchParagraph`/`ResearchList`/`ResearchCallout`/`ResearchMetrics`/`ResearchMetric`/`ResearchTrend` → awalan `InfoCard…`;
  * `CommunityResearchCard` → `CommunityInfoCard`, dan `CommunityPostResearch` → `CommunityPostInfoCard`;
  * slot `CommunityFeedBuilders.researchCard` → `infoCard`, dengan `CommunityInfoCardDetails.card`.

  Nama `CommunityCard` tidak dipakai karena sudah ada untuk komponen lain.

## 1.59.0

* **Kartu research di post** (butuh migrasi server 0199). Post resmi dari layanan research (misalnya @olt_research) membawa elemen lampiran `{"type": "research", ...}` berisi dokumen layout-as-data. Library kini menampilkannya sebagai kartu, **menggantikan** isi teks polos post. Teks polos tetap dikirim server untuk app lama, pencarian, dan notifikasi.
  * Entity `PostResearch` → `ResearchDocument` (badge, judul, subjudul, headline, blok, disclaimer). Bloknya `ResearchParagraph`, `ResearchList` (bernomor atau berpoin), `ResearchCallout`, dan `ResearchMetrics` (`ResearchMetric` dengan `ResearchTrend` naik/turun/datar). Field baru `Post.research` di-parse dari lampiran post.
  * Blok yang tidak dikenal dan field tambahan dilewati. Dokumen yang `version`-nya bukan 1 diabaikan, sehingga post kembali menampilkan teks polos. Maksimal 20 blok dipakai, dan teks ditampilkan apa adanya.
  * Widget `CommunityResearchCard`:
    * kotak kode saham di samping judul sumber, badge, headline tebal, paragraf, chip metrik berwarna sesuai tren, daftar bernomor dengan kotak angka, kotak "Poin utama", dan disclaimer kecil;
    * bisa dibuka/ditutup: tertutup di feed, terbuka di detail post.
  * Slot builder baru `CommunityFeedBuilders.researchCard` (`CommunityResearchDetails`: post, research, `initiallyExpanded`). App yang punya kartu post sendiri cukup menaruh `CommunityPostResearch(details: d)` di tempat isi post.

## 1.58.0

* **Bagikan post ke beberapa tujuan sekaligus** (butuh migrasi server 0198). Interface baru `MultiShareRepository`, diimplementasikan `ChatExtrasRepositoryImpl`:
  * `shareLimits()` membaca `get_share_limits`: `ShareLimits(maxTargets, perHour)`. Batas ditentukan server, tidak bisa diubah dari Hub.
  * `searchShareTargets(query)` membaca `search_share_targets`: orang, grup, dan room saham, termasuk yang belum punya chat dengan kita. Hasilnya `ShareTarget` dengan `canSend` dan `reason` (`ShareTargetReason`). Query kosong tidak memanggil server.
  * `sharePostToTargets(postId, targets, body:)` memanggil `share_post_to_targets` dengan `ShareTargetRequest(ShareTargetRef.room/user/stock, clientId:)`. Hasilnya satu `ShareDelivery` per tujuan (terkirim atau gagal beserta `CommunityException`), sehingga satu tujuan yang gagal tidak menggagalkan yang lain. Kirim ulang dengan `clientId` yang sama tidak membuat pesan dobel.
* Teks baru untuk kode error `too_many_targets`, `duplicate_target`, `blocked`, `not_member`, `user_not_found`, dan `invalid_target`, serta `CommunityShareTargetText.shareTargetReason(...)` untuk menampilkan alasan sebuah tujuan tidak bisa atau akan menjadi permintaan pesan.

## 1.57.0

* **Dialog dan baris daftar blokir bisa diseragamkan dengan app:** `CommunitySettingsBuilders` punya slot baru `blockedUsersDialog` (`CommunityBlockedUsersDialogDetails`: judul, label tutup, `onClose`, dan `body` berisi daftar) dan `blockedUserTile` (`CommunityBlockedUserTileDetails`: user, waktu blokir, label, status `pending`, `onUnblock`). Dialog dari pengaturan maupun dari tombol "Kelola" sama-sama memakai slot ini.
* Status muat, kosong, dan gagal di daftar blokir kini memakai komponen pengaturan (`loading`, `empty`, `error`) dengan area baru `CommunitySettingsArea.blockedUsers`, sehingga ikut tampilan yang sudah diatur app.
* `CommunityBlockedUsers(scrollable: false)` menyusun baris dalam `Column` biasa, untuk ditaruh di dalam dialog yang sudah punya scroll sendiri.

## 1.56.0

* **Daftar akun yang diblokir:** akun yang sudah diblokir tidak muncul lagi di pencarian, feed, maupun pesan, sehingga sebelumnya tidak ada jalan untuk membuka blokirnya. Sekarang tersedia daftar "Akun yang diblokir" (terbaru di atas) dengan tombol "Buka blokir" plus konfirmasi di tiap baris.
  * `BlockListRepository.blockedUsers()` dan entity `BlockedUser` (user + waktu blokir). `ProfileRepositoryImpl` membacanya langsung dari tabel `blocks` milik user sendiri beserta profil yang diblokir; tidak perlu migrasi server.
  * Widget `CommunityBlockedUsers`, dialog `showCommunityBlockedUsers(context)`, dan `communityBlockedUsersAvailable(context)` untuk mengecek apakah repository mendukung daftar ini.
  * `CommunityAccountSettings` punya bagian baru "Akun yang diblokir" (`CommunityAccountTileKind.blockedUsers`).
* **Tombol "Kelola" setelah memblokir:** pesan "{nama} diblokir" kini punya aksi "Kelola" yang langsung membuka daftar blokir, tetap berfungsi walau kartu post atau komentar asalnya sudah hilang dari layar.
* `showCommunityMessage` menerima `actionLabel` dan `onAction` opsional.

## 1.55.3

* **Feed hanya me-rebuild kartu yang berubah:** like, reaksi, bookmark, edit, jumlah komentar, serta buka/tutup komentar inline kini hanya me-rebuild kartu post yang bersangkutan. List feed sendiri hanya di-rebuild bila susunannya berubah (urutan atau jumlah post, pin, status muat, banner post baru, dan sejenisnya). Setiap kartu memilih datanya sendiri dari `FeedState` lewat `BlocSelector`.

## 1.55.2

Item list tidak lagi dibuat ulang dari nol saat ada item baru di atas atau urutan berubah. Sebelumnya semua item yang terlihat dibuang lalu dibuat ulang, sehingga gambar dan harga live sempat kosong (berkedip) dan state per item bisa hilang.

* **Feed:** post baru hasil refresh tidak membuat ulang kartu post di bawahnya.
* **Pesan chat dan chat support tamu:** pesan masuk tidak membuat ulang bubble yang sudah tampil. Baris pesan kini selalu memakai pembungkus yang sama, dengan pemisah tanggal sebagai bagian opsional.
* **Daftar chat:** room yang naik ke atas karena pesan baru ikut berpindah bersama tile-nya; avatar tidak dimuat ulang.
* **Notifikasi:** notifikasi baru tidak membuat ulang baris di bawahnya, dan baris terakhir tidak lagi berganti pembungkus saat halaman berikutnya dimuat.
* **Komentar:** setiap baris komentar punya key sendiri, sehingga state per komentar tidak bergeser ke komentar lain saat komentar baru masuk di atas.

## 1.55.1

* **Kartu post tidak lagi berkedip saat komentar inline dibuka/ditutup:** sebelumnya bentuk widget berubah dari kartu polos menjadi kartu yang dibungkus `Column`, sehingga seluruh kartu dibuat ulang (state kartu saham, gambar, dan poll hilang lalu dimuat ulang). Sekarang kartu selalu berada di posisi yang sama dan hanya bagian komentar di bawahnya yang ditambah atau dilepas.

## 1.55.0

* **`CommunityWindowControls` (baru):** host app bisa menandai area tombol jendela di pojok kiri atas (misalnya tombol merah-kuning-hijau macOS saat title bar disembunyikan) dengan membungkus `MaterialApp` memakai `CommunityWindowControls(size: Size(80, 30), child: ...)`. Default-nya `Size.zero`, jadi tanpa pembungkus tampilan tidak berubah.
* **Tampilan layar penuh menghindari tombol jendela:** header viewer gambar bergeser ke kanan sebesar lebar area itu, sedangkan halaman gambar bantuan dan pemutar video menurunkan app bar-nya di bawah area itu.

## 1.54.2

* **Tombol `$` di composer:** bila postingan sudah berisi cashtag (misalnya `$AADI` dari halaman saham), composer tidak lagi menambah `$` kedua; kursor langsung ditaruh di akhir teks.

## 1.54.1

* **Daftar reaksi:** judul "Reaksi" kini punya jarak dari tepi atas dan dari tombol tutup.
* **Buka profil dari daftar reaksi:** mengetuk pengguna menutup dialog lebih dulu, lalu membuka profil dari postingan asalnya, sehingga host app memakai alur profilnya sendiri (misalnya navigator Stream) dan bukan halaman baru di atas dialog.

## 1.54.0

Butuh migrasi server 0196 (`set_post_reaction`, `post_reactors`, kolom `my_reaction` dan `reaction_summary` pada postingan, kunci config `post_reactions`). Tanpa migrasi itu, 👍 tetap berjalan lewat like lama dan emoji lain menampilkan pesan "reaksi belum tersedia".

* **Reaksi emoji di postingan:** satu reaksi per orang per postingan dengan emoji 👍 ❤️ 😂 😮 😢 🔥 (daftar dari config server). Tombol suka tetap memberi 👍; tahan, klik kanan, atau arahkan kursor sebentar untuk memilih emoji lain. Memilih emoji yang sama mencabut reaksi.
* **Ringkasan reaksi:** emoji teratas dan teks "Kamu dan N lainnya" tampil di postingan, sinkron realtime antarperangkat.
* **Daftar yang bereaksi:** sheet dengan tab "Semua" dan tab per emoji, bergulir dengan cursor.
* **Notifikasi:** reaksi selain 👍 tampil sebagai "... memberi reaksi ❤️ pada postingan Anda".
* **API baru untuk host app:** `CommunityReactionPicker`, `CommunityPostReactionSummary`, `showCommunityPostReactors`, `PostReactionRepository`, field `myReaction`/`reactionSummary`/`reactionChoices`/`onReact`/`onShowReactors` pada detail action bar, dan `react(post, emoji)` di cubit feed, detail, pencarian, dan trending.

## 1.53.0

* **Gambar di chat ala WhatsApp:** foto di bubble chat (chat komunitas, CS, dan chat tamu) kini menempel penuh sampai tepi bubble tanpa padding, dengan sudut mengikuti lengkung bubble. Teks pesan tampil di bawah foto. Foto tanpa teks menampilkan jam dan status baca di pojok kanan bawah foto, di atas latar gelap transparan. Nama pengirim dan kutipan balasan tetap di atas foto.
* Pemberitahuan moderasi pada pesan sendiri hanya memakan ruang saat pesan memang ditahan atau disembunyikan.

## 1.52.0

* **Seret file ke chat:** file dari Explorer/Finder atau browser bisa diseret ke room chat. Saat file melayang di atas room, muncul petunjuk "Lepas file di sini untuk dikirim"; setelah dilepas, file masuk ke antrean lampiran composer dan diperiksa dengan aturan yang sama seperti tombol lampiran (format, ukuran, maksimal 4 file). Folder diabaikan, dan drop diabaikan saat sedang mengedit pesan atau mengunggah.
* **Dependensi baru:** `desktop_drop` ^0.8.4 (plugin native untuk Windows, macOS, Linux, dan web). Aplikasi perlu build ulang penuh, bukan hanya hot reload.
* **String baru:** `dropFilesHere`.

## 1.51.0

Butuh migrasi server 0193 (`set_room_pinned`, kolom `pinned_at` pada ringkasan room, event `room_pinned`). Tanpa migrasi itu, daftar chat tetap berjalan seperti biasa, tetapi menyematkan chat akan gagal.

* **Sematkan chat ala WhatsApp:** menu chat (tekan lama atau klik kanan) kini punya "Sematkan chat" dan "Lepas sematan". Chat yang disematkan tampil tepat di bawah CS, yang terakhir disematkan paling atas, dan tidak bergeser walau ada pesan baru. Chat lain tetap naik ke atas saat ada pesan baru. Batas jumlah sematan ditentukan server (bawaan 3) dengan pesan `errorPinLimit`.
* **Sinkron antarperangkat:** perubahan sematan dari perangkat lain diterima lewat event `room_pinned` dan langsung mengurutkan ulang daftar.
* **Ikon pin:** baris chat bawaan menampilkan ikon pin untuk CS dan chat yang disematkan.
* **API:** `ChatRoom.pinnedAt`, `ChatRoom.canPin`, `RoomPinRepository` (`setRoomPinned`, `watchRoomPins`), `RoomPinChange`, `ChatListCubit.setPinned`, `RoomTile.onPin`/`onUnpin`, `CommunityRoomTileDetails.onPin`/`onUnpin`, serta string `pinChat`, `unpinChat`, `errorPinLimit`.
* **Perhatian:** `CommunityRoomActionKind` mendapat nilai `pin` dan `unpin`. `switch` yang exhaustive atas enum ini di aplikasi perlu ditambah kedua kasus tersebut.

## 1.50.4

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Daftar chat kembali ter-update secara realtime:** sinyal aktivitas room (`room_activity`) dan penghapusan room (`room_removed`) kini memakai satu channel bersama untuk topik `user:<id>`. Sebelumnya keduanya membuka channel terpisah pada topik yang sama, sehingga server menutup join pertama dan daftar chat tidak menerima pesan baru sampai panel dibuka ulang.
* **Internal:** `RealtimeGateway.serverBroadcasts` berbagi satu channel per topik dan membagikan event ke setiap pendengar sesuai nama event-nya.

## 1.50.3

Tidak butuh migrasi server. Tidak ada breaking change pada API publik. Menggantikan tag 1.50.2 yang terbit tanpa kenaikan versi di pubspec; isinya sama.

* **Thumbnail notifikasi tidak lagi tampil rusak:** gambar di notifikasi baru muncul setelah benar-benar berhasil dimuat. Bila alamat gambar mati, tidak bisa dijangkau, atau ternyata bukan gambar, thumbnail disembunyikan tanpa menyisakan kotak kosong.
* **Penanda belum dibaca di kiri gambar:** pada baris bawaan, titik belum dibaca kini berada di kiri thumbnail.
* **API:** `CommunityNotificationThumbnail` mendapat parameter `margin` yang hanya dipakai saat gambar tampil.

## 1.50.1

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Gambar di notifikasi pengumuman:** notifikasi yang membawa gambar, misalnya pengumuman Hub bergambar, kini menampilkan gambarnya di kanan seperti notifikasi postingan. Notifikasi transaksi OLT yang membawa `image_url` ikut menampilkannya.
* **API baru:** getter `AppNotification.imageUrl` (hanya alamat http/https) dan `AppNotification.hasImage`. `CommunityNotificationThumbnail` memakai gambar post bila ada, lalu `imageUrl`.

## 1.50.0

Pengelompokan penuh butuh migrasi server pengelompokan notifikasi (0191). Server lama tetap jalan: notifikasi tampil seperti sebelumnya, hanya tanpa thumbnail dan nama kedua. Tidak ada breaking change pada API publik.

* **Notifikasi dikelompokkan ala Instagram:** like, follow, komentar di post, dan balasan ke komentar kini menyebut dua pelaku terbaru beserta sisanya, misalnya "Alice, Bob, dan 98 lainnya menyukai postingan Anda" atau "Alice dan Bob mulai mengikuti Anda". Like membedakan postingan dan komentar, bukan lagi "konten". Nama pelaku ditebalkan.
* **Avatar bertumpuk dan thumbnail post:** baris dengan lebih dari satu pelaku menampilkan dua foto profil bertumpuk, dan baris tentang sebuah post menampilkan gambar pertama post di kanan.
* **Tidak ada baris ganda saat menggulir:** notifikasi grup yang naik ke atas tidak muncul dua kali saat halaman berikutnya dimuat.
* **API baru:** widget `CommunityNotificationAvatars` dan `CommunityNotificationThumbnail`, getter `AppNotification.postAttachment`, `replyScope`, `knownActors`, `totalActors`, serta `CommunityNotificationDetails.highlight` (bagian judul yang ditebalkan).

## 1.49.2

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Panah penampil gambar tepat di tengah:** tombol gambar sebelumnya dan berikutnya di penampil gambar kini menampilkan panah utuh tepat di tengah lingkarannya. Sebelumnya panah sedikit dimampatkan dan bergeser ke kanan.

## 1.49.1

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Tombol tutup penampil seragam di kanan:** halaman gambar lampiran Pusat Bantuan dan pemutar video kini menaruh tombol tutup di kanan atas, sama seperti penampil gambar. Di pemutar video, tombol "Buka di pemutar video" berada tepat di kiri tombol tutup. Judul di kedua halaman kini berwarna putih sehingga terbaca di latar hitam.

## 1.49.0

Butuh migrasi server 0188 untuk menampilkan lampiran. Server lama tetap jalan (artikel tampil tanpa lampiran). Tidak ada breaking change pada API publik.

* **Lampiran di artikel Pusat Bantuan:** artikel kini bisa membawa sampai 10 lampiran PDF, gambar (JPEG/PNG/WebP), atau video (MP4/WebM/MOV) yang dipasang staf Konten Layanan di Hub. Lampiran tampil di bawah jawaban dengan nama, jenis, dan ukuran; gambar punya thumbnail dan dibuka di layar penuh yang bisa di-zoom, video diputar di dalam aplikasi (Windows/Linux lewat pemutar sistem), PDF dibuka dengan aplikasi bawaan. Lampiran ikut tersimpan di cache offline Pusat Bantuan.
* **API baru:** `HelpArticle.attachments` (`HelpAttachment`, `HelpAttachmentKind`), slot `CommunityHelpBuilders.attachment` (`CommunityHelpAttachmentDetails`), widget `attachments` di `CommunityHelpArticleDetails`, serta `onOpenAttachment` (`CommunityHelpAttachmentOpener`) di `openCommunityHelpArticle` dan `CommunityHelpArticleView`. `openHelpAttachment` diekspor sebagai perilaku bawaan. URL lampiran dibentuk dari bucket publik `faq-files` dengan path yang divalidasi; path lain diabaikan.

## 1.48.0

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Bingkai popup aksi bisa diganti dan punya tombol tutup:** slot baru `CommunitySharedBuilders.sheetDialog` (`CommunitySheetDialogDetails`: `child`, `onClose`) membungkus popup aksi yang tampil di layar lebar, sehingga host bisa memakai gaya dialognya sendiri. Bawaannya kini punya tombol tutup di kanan atas. `CommunitySheetPresentation.isDialog(context)` memberi tahu isi popup apakah sedang tampil sebagai dialog atau bottom sheet, misalnya untuk memberi ruang tombol tutup di header.

## 1.47.0

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Popup aksi di desktop, bottom sheet hanya di ponsel:** menu aksi anggota grup, aksi pesan, aksi room, bagikan post ke chat, dan pengaturan lonceng Trade Share kini tampil sebagai dialog di tengah layar (lebar maksimal 440) bila jendela aplikasi lebar. Keputusan memakai ukuran jendela, bukan lebar panel, sehingga community yang dibuka di panel samping desktop tidak lagi memunculkan bottom sheet. Bottom sheet hanya dipakai bila lebar jendela di bawah 700, atau di Android/iOS (termasuk web di ponsel) saat sisi terpendek layar di bawah 600, misalnya ponsel dalam posisi landscape.

## 1.46.1

Tidak butuh migrasi server. Tidak ada perubahan kode.

* **LICENSE dalam bahasa Inggris:** teks lisensi ditulis ulang dalam bahasa Inggris dengan format lisensi proprietary yang baku (hak cipta, batasan penggunaan, penafian garansi, dan dependensi pihak ketiga). Teks ini yang tampil di halaman lisensi open source aplikasi host.

## 1.46.0

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Foto chat tidak lagi disimpan ke disk:** gambar lampiran di gelembung pesan DM dan grup, info pesan, permintaan pesan, serta viewer yang dibuka dari sana hanya ada di cache memori. Gambar feed, avatar, banner, dan link preview tetap memakai cache disk.
* **Lampiran yang dibuka dibersihkan:** di desktop, dokumen dan video yang dibuka dari chat (termasuk chat CS) disimpan sementara di `<temp>/rendezvous_community/downloads` agar bisa dibuka aplikasi bawaan. Folder itu kini dikosongkan saat paket dimulai, `signOut()`, `deleteMyAccount()`, `clearLocalCache()`, dan saat user berganti. File yang masih terbuka di aplikasi lain dilewati dan dihapus pada kesempatan berikutnya.

## 1.45.0

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Cache offline terenkripsi:** `RendezvousCommunity.initialize(offlineCacheKey: ...)` menerima fungsi yang mengembalikan kunci 256-bit (64 karakter hex). Bila diisi, database offline di `dart:io` dibuka dengan SQLite3MultipleCiphers (`PRAGMA hexkey`), sehingga daftar chat, pesan, feed, outbox, dan nilai lokal tidak terbaca dari file. Host wajib memilih mesin itu di `pubspec.yaml` aplikasinya (`hooks.user_defines.sqlite3.source: sqlite3mc`) dan menyimpan kuncinya di penyimpanan aman.
* File lama yang belum terenkripsi, atau yang tidak bisa dibuka dengan kunci saat ini, dihapus lalu dibuat ulang. Isinya hanya salinan dari server.
* Bila kunci tidak valid atau enkripsi ternyata tidak aktif (file masih berheader SQLite polos), paket tidak menulis ke disk dan cache disimpan di memori saja.
* Tanpa `offlineCacheKey` perilakunya sama seperti sebelumnya. Cache gambar dan web tidak berubah.

## 1.44.1

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Perbaikan popup tetap di tengah setelah jendela dilebarkan:** bila `presentation` host berubah saat popup masih tampil, popup kini pindah ke tampilan yang baru. Dialog yang terbuka ditutup lalu kartu yang sama muncul di `CommunityPromoPopupSlot`, dan sebaliknya. Tidak ada event `impression` atau `dismiss` tambahan. Sebelumnya dialog tetap terbuka di tengah, dan popup inline hilang begitu saja.

## 1.44.0

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Popup promo tanpa dialog:** `CommunityPromoPopupHost(presentation: CommunityPromoPopupPresentation.inline)` menampilkan popup di `CommunityPromoPopupSlot` yang dipasang host di dalam halaman, misalnya sebagai kartu di pojok kanan bawah. Tidak ada lapisan gelap, dan halaman di belakangnya tetap bisa dipakai. Aturan frekuensi, satu popup per sesi, serta event `impression`/`click`/`dismiss` sama dengan mode dialog. Bawaannya tetap `dialog`.
* **Baru:** `CommunityPromoPopupDetails.inline` dan `CommunityPromoPopupCard(inline:)`, agar slot `system.popup` bisa memakai tata letak ringkas. Kartu bawaan tampil tanpa `SafeArea`/`Center` dan dengan bayangan saat inline.

## 1.43.0

Butuh server migrasi `0184` agar isi notifikasi info bisa sampai 5.000 karakter. Di server lama semuanya berjalan seperti sebelumnya. Tidak ada breaking change pada API publik.

* **Isi notifikasi info panjang:** server kini hanya mengirim cuplikan ±280 karakter di daftar notifikasi dan push, ditandai `body_truncated: true`. Halaman info langsung menampilkan cuplikan itu, lalu memuat isi lengkapnya lewat `get_app_notice`. Slot `system.notice` menerima isi lengkap setelah dimuat. Bila gagal dimuat, cuplikan tetap terbaca dan tidak muncul pesan "tidak tersedia".
* Notice tanpa `bodyTruncated`, misalnya yang dibuat host dari banner strip, ditampilkan apa adanya tanpa permintaan ke server.
* **Baru:** `CommunityNotice.bodyTruncated` (opsional, bawaan `false`).

## 1.42.0

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Header halaman info bisa diganti:** slot baru `CommunitySystemBuilders(noticeHeader: (context, d, fallback) => ...)` dengan `CommunityNoticeHeaderDetails` (`title`, `onBack`) menggantikan `AppBar` di `CommunityNoticePage`, misalnya agar halaman info yang dibuka di panel samping host memakai header panel sendiri. `onBack` berisi aksi kembali bila halaman bisa di-pop. Tanpa slot ini halaman tetap memakai `AppBar` seperti sebelumnya.

## 1.41.0

Butuh server migrasi `0183` agar riwayat banner berlaku per akun. Di server lama perilakunya sama seperti 1.40.0. Tidak ada breaking change pada API publik.

* **Perbaikan "sekali per pengguna" muncul lagi setiap login:** riwayat tayang strip dan popup serta banner yang ditutup sebelumnya hanya disimpan di database offline user, yang dihapus saat logout. Kini server mengirim `seen_at` dan `dismissed_at` per banner untuk user yang login, dan library memakai waktu terbaru antara catatan perangkat dan server. Frekuensi `once`/`daily` dan strip yang ditutup tetap berlaku setelah logout, instal ulang, `offlineCache: false`, maupun di perangkat lain.
* **Menunggu konfigurasi milik user:** setelah login, strip dan popup menunggu konfigurasi yang disusun server untuk user itu (`config.viewer_id`), jadi konfigurasi tamu atau akun sebelumnya tidak lagi memicu tayangan ulang. `ClientConfigService.refresh()` setelah ganti user tidak menumpang permintaan lama yang masih berjalan. Konfigurasi kini juga dimuat ulang saat logout, jadi strip untuk tamu langsung tampil tanpa menunggu refresh berkala.
* **Rasio gambar popup dari Hub:** pilihan **4:5** atau **1:1** di Hub kini dikirim server (`image_ratio`) dan dipakai langsung untuk kotak gambar popup. Sebelumnya rasio ditebak dari gambar setelah dimuat, sehingga sebelum gambar selesai dimuat kotaknya selalu 16:9 dan bentuk popup tidak mengikuti pilihan Hub. Banner lama tanpa `image_ratio` tetap memakai rasio gambar.
* **Baru:** `CommunityBanner.imageAspectRatio`, `CommunityPromoPopupDetails.imageAspectRatio`, `CommunityBanner.seenAt`, `dismissedAt`, `dismissedByUser`; `ClientConfig.viewerId`, `viewerKnown`, `isFor(userId)`; `ClientConfigService(currentUserId:)`; `CommunityStripViews.readyFor(config)`.

## 1.40.0

Butuh server migrasi `0182`. Di server lama tidak ada notifikasi info, dan semuanya berjalan seperti sebelumnya. Tidak ada breaking change pada API publik.

* **Notifikasi info dari Banner & Popup:** banner yang dikirim juga sebagai notifikasi kini datang sebagai notifikasi info (`announcement` dengan `notice_id` di payload), bukan kampanye Komunitas. Di daftar notifikasi ikonnya mengikuti level (info, peringatan, penting). Diketuk dari daftar notifikasi maupun dari push, notifikasi ini membuka **halaman info di dalam aplikasi**: judul, waktu kirim, gambar (bila ada), isi yang bisa disalin, dan tombol tautan berlabel `cta_label`. Halaman ini tidak terhubung ke Stream.
* **Tautan di halaman info** memakai `onBannerLink` yang sama dengan banner, jadi deep link seperti `olt://mock-trading` bisa ditangani aplikasi. Tautan `https` yang tidak ditangani dibuka lewat dialog konfirmasi seperti biasa.
* **Builder:** slot opsional `CommunitySystemBuilders.notice` dengan `CommunityNoticeDetails` (`notice`, `icon`, `levelLabel`, `openLabel`, `timeLabel`, `onOpen`). Tanpa slot ini dipakai tampilan bawaan.
* **Baru:**
  * `CommunityNotice`, `NoticeRepository`, `CommunityNoticePage(notice:, noticeId:)`, `CommunityNoticeView`, dan `openCommunityNotice(context, notice:, noticeId:, onBannerLink:)`.
  * `CommunityNoticeDependencies` untuk `CommunityFeatureScope`. `RendezvousCommunity` sudah menyediakannya.
  * `AppNotification.noticeId` dan `isNotice`.
* Push dengan `notice_id` diarahkan `openCommunityPush` ke halaman info: konten dimuat lewat `get_app_notice`, dengan pesan "Informasi ini tidak tersedia lagi." dan tombol Coba lagi bila gagal. Push OLT (`onOltNotificationTap`) tidak berubah.

## 1.39.0

Butuh server migrasi `0181` agar Hub bisa memilih frekuensi strip. Di server lama strip berfrekuensi "sekali per pengguna". Tidak ada breaking change pada API publik.

* **Frekuensi banner strip:** strip kini mengikuti frekuensi dari Hub seperti popup: sekali per pengguna, sekali sehari, atau setiap buka aplikasi. Sekali muncul, strip tetap tampil di semua host sampai aplikasi ditutup; setelah itu mengikuti frekuensinya. Strip yang tidak lagi jatuh tempo tidak memakan jatah `maxVisible`. Riwayat disimpan per pengguna di perangkat (`banner_strips:`), terpisah dari popup.
* **Statistik strip:** strip kini mencatat tayang (sekali per banner per sesi, walau tampil di beberapa `CommunityBannerHost`), klik tombol tautan, dan tutup ke `record_banner_event`. Sebelumnya hanya popup yang tercatat, jadi statistik tayang strip di Hub selalu 0. Pengunjung yang belum login tidak mengirim statistik.
* Baru: `CommunityStripViews` (diekspor) dan `CommunityStripViewDependencies` untuk `CommunityFeatureScope`. `RendezvousCommunity` sudah menyediakannya; dependensi buatan sendiri tanpa interface ini tetap jalan seperti sebelumnya, tanpa frekuensi dan statistik strip.
* `CommunityBannersCubit(views:)` opsional, `CommunityBannersCubit.opened(banner)` mencatat klik, dan `visibleBanners(max: null)` mengembalikan semua tanpa batas. Tanda tangan `CommunityBannerHost`, `CommunityBannerScope`, `CommunityBannerCard`, slot `system.banner`, dan `CommunityPromoPopupHost` tidak berubah.
* `PromoPopupHistoryRepositoryImpl(prefix:)` opsional.

## 1.38.3

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Label tombol banner strip:** tombol tautan di banner strip kini memakai label yang diisi di Hub (`cta_label`), sama seperti popup. Sebelumnya strip selalu berlabel "Selengkapnya"/"Learn more". Label kosong tetap memakai teks bawaan.
* **Banner per level:** `CommunityBannerHost(levels:)` hanya menampilkan banner dengan level tertentu, disaring sebelum `maxVisible`. `CommunityBannerScope(levels:, child:)` memberi level bawaan untuk host di dalamnya, termasuk banner di feed; `levels` milik widget tetap didahulukan. Contoh: peringatan dan kritis di bawah header host untuk semua menu, info hanya di feed.
* `visibleBanners` dan `CommunityBannersCubit` menerima `levels` opsional.

## 1.38.2

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Coba lagi langsung bertanya ke server:** `TokenManager.cooldownRecheck` bawaannya kini 30 detik (sebelumnya 5 menit). Di 1.38.1, menekan Coba lagi dalam 5 menit setelah ditolak tetap memakai penolakan yang diingat, jadi jeda yang sudah dimatikan atau diperpendek di Hub baru terasa setelah app dibuka ulang. Ingatan 30 detik hanya mencegah banyak layar memanggil auth-bridge bersamaan.

## 1.38.1

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Perubahan jeda di Hub cepat terasa:** `TokenManager` kini mengingat penolakan `account_rejoin_cooldown` paling lama 5 menit (`cooldownRecheck`), lalu bertanya lagi ke server. Sebelumnya penolakan diingat sampai `retry_at`, jadi bila Kepatuhan memperpendek atau mematikan jeda, app yang sedang terbuka tetap menampilkan sisa waktu lama sampai ditutup. Sisa waktu yang tampil tetap dihitung dari `retry_at` server.
* `CommunityErrorView` untuk akun dalam masa tunggu atau di-ban kini menampilkan **Coba lagi** di samping **Hubungi CS**.

## 1.38.0

Butuh server migrasi `0175` dan auth-bridge terbaru untuk masa tunggu. Di server lama semuanya berjalan seperti sebelumnya. Tidak ada breaking change pada API publik.

* **Masa tunggu setelah hapus akun:** login yang ditolak karena akun komunitas baru dihapus kini menampilkan "Akun komunitas Anda baru saja dihapus. Anda bisa bergabung lagi dalam 3 hari." (sisa waktu dalam jam, atau hari bila 48 jam atau lebih), bukan error umum. `CommunityErrorView` mengganti tombol "Coba lagi" dengan **Hubungi CS**, yang membuka pengaduan tamu (`openCommunityGuestSupport`) bila `CommunityGuestSupportScope` atau `RendezvousCommunity` tersedia.
* **Akun yang di-ban** kini juga mendapat pesan jelas, "Akun Anda diblokir dari fitur komunitas.", dengan tombol Hubungi CS yang sama.
* `TokenManager` mengingat penolakan masa tunggu per login host sampai waktunya habis, jadi layar dan refresh terjadwal tidak memanggil auth-bridge berulang kali.
* **Dialog hapus akun** menyebut lama masa tunggu sebelum pengguna menekan Hapus, dari konfigurasi server.
* Respons auth-bridge `403` kini dipetakan ke `CommunityErrorKind.forbidden` (sebelumnya `unknown`), dan `retry_at` menjadi `CommunityException.retryAfter`.
* **API baru:** `ClientConfig.rejoinCooldown` (`Duration?`, null bila server belum mengirim `account_rejoin_cooldown_hours`), `CommunityErrorViewDetails.onContactSupport` dan `contactSupportLabel`, `DeleteAccountDialog.rejoinCooldown`, serta `CommunityErrorText.waitDuration`.

## 1.37.0

Tidak butuh migrasi server. Tambahan nilai enum `CommunityRoomNoticeKind.accountDeleted`: `switch` host yang lengkap tanpa cabang `_` perlu menambah cabang ini.

* **Chat dengan akun yang sudah dihapus:** chat langsung yang lawan bicaranya sudah menghapus akun kini berjudul "Akun terhapus" (di header, daftar chat, sheet bagikan postingan, dan info grup), subjudul header "Akun ini sudah dihapus", dan avatar bawaan berikon orang dicoret. Sebelumnya judul kosong, avatar "?", dan subjudul hanya "@". Header tidak lagi membuka profil saat diketuk. Riwayat chat tetap bisa dibaca.
* Strip baru di atas pesan menjelaskan bahwa pengguna sudah menghapus akunnya, lewat slot `roomNotice` dengan `kind` `accountDeleted`, sehingga host bisa mengganti tampilannya.
* **API baru:** getter `UserSummary.isDeleted` (username kosong atau hasil penghapusan akun `deleted_` + 12 hex) dan `ChatRoom.partnerDeleted` (chat langsung dengan lawan bicara terhapus atau tidak ada), untuk builder host seperti `roomHeader`, `roomTile`, `roomAvatar`, dan `shareTarget`.

## 1.36.0

Notifikasi mention di grup butuh server migrasi `0173`. Tanpa itu, saran dan tautan mention di grup tetap jalan, tetapi orang yang disebut hanya mendapat notifikasi pesan biasa. Tidak ada breaking change pada API publik.

* **Mention di grup:** chat grup kembali bisa memakai `@`, tetapi saran hanya berisi anggota grup itu sendiri (tanpa diri sendiri), diambil dari daftar anggota room tanpa memanggil server. `@nama` di bubble grup ditautkan seperti di room saham. Saran dan tautan `$KODE` di grup tetap mati.
* Chat langsung dan chat CS tidak berubah dari 1.35.0: tanpa saran `@`/`$` dan tanpa tautan.
* **API baru:** parameter `enableStockSuggestions` (bawaan true) dan `userSuggestions` (sumber saran `@` sendiri) di `CommunityComposerField`, typedef `CommunityUserSuggestions`, dan field yang sama di `CommunityComposerDetails` untuk composer chat buatan host.

## 1.35.0

Butuh server migrasi `0172` untuk pengaturan mention. Di server lama bagian Mention tidak tampil dan saran `@` tetap seperti sebelumnya. Tidak ada breaking change pada API publik.

* **Siapa yang bisa menyebut saya:** bagian baru "Mention" di `CommunityAccountSettings` dengan pilihan Semua orang, Hanya yang saya ikuti, atau Tidak ada. Orang yang tidak diizinkan tetap bisa menulis `@nama`, tetapi pemilik akun tidak mendapat notifikasi dan namanya tidak muncul di saran `@`. Staf dan akun resmi selalu boleh menyebut. Aturannya ditegakkan di server.
* **Saran `@` di kolom ketik** memakai `MentionPolicyRepository.searchMentionableUsers` bila repository profil mendukungnya, sehingga pengguna yang tidak bisa disebut tidak ditawarkan. Repository profil buatan host yang tidak mengimplementasikannya tetap memakai `searchUsers`.
* **Chat langsung, grup, dan CS tanpa mention dan cashtag:** kolom ketik (termasuk saat mengedit pesan) tidak lagi menampilkan saran `@` dan `$`, dan `@nama` atau `$KODE` di bubble tampil sebagai teks biasa tanpa tautan. Room saham tidak berubah. Kartu saham tetap bisa dikirim lewat tombolnya.
* **Bottom sheet komunitas di root navigator:** semua bottom sheet bawaan (aksi pesan, aksi room, bagikan postingan, info grup, bar profil Berbagi Trade) kini dibuka di root navigator dengan drag handle, sehingga barrier menutupi seluruh app host.
* **API baru:** enum `MentionPolicy`, interface `MentionPolicyRepository` (`getMentionPolicy`, `setMentionPolicy`, `searchMentionableUsers`; diimplementasikan `ProfileRepositoryImpl`), widget `CommunityMentionPolicySettings`, `communityMentionPolicyAvailable`, slot `CommunitySettingsBuilders.mentionPolicy` dengan `CommunityMentionPolicyDetails` (`policy`, `title`, `hint`, `options`, `saving`, `onChanged`), dan `CommunitySettingsArea.mentionPolicy`.

## 1.34.1

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Gambar post tidak lagi macet sebagai kotak kosong:** request gambar di `CommunityImageLoader` kini punya batas waktu (bawaan 30 detik) dan dicoba ulang sekali bila habis. Sebelumnya satu request yang macet membuat gambar di feed tampil sebagai placeholder kosong sampai app ditutup, walaupun viewer bisa membukanya.
* `CommunityImageProvider` membuang gambar yang gagal dari image cache Flutter, seperti `NetworkImage`, sehingga gambar dimuat ulang saat post tampil lagi (misalnya setelah di-scroll keluar dan masuk) dan tidak tertahan di status gagal.
* **API baru:** parameter `timeout` dan `attempts` di konstruktor `CommunityImageLoader` (bawaan 30 detik dan 2 percobaan).

## 1.34.0

Tidak butuh migrasi server. Tidak ada perubahan API publik.

* **Header section pencarian dan trending mengikuti tema host:** judul "Pengguna", "Saham & Indeks", "Hashtag", "Hashtag trending", dan header komentar bawaan di detail post kini memakai `CommunityStyle.typography.sectionTitle` apa adanya. Sebelumnya ukurannya dipaksa 16. Ikon section dan panah "Lihat semua" mengikuti ukuran judul (ukuran font + 4). Dengan tema bawaan judul menjadi 15 dan ikon 19; host yang mengatur `sectionTitle` sendiri kini mendapat ukuran itu.

## 1.33.0

Butuh server migrasi `0170` untuk saklar baru. Di server yang baru punya `0169`, saklar tidak tampil dan fitur kontrol komentar lain tetap jalan. Tidak ada breaking change pada API publik.

* **Matikan komentar di semua postingan:** saklar baru di bagian Komentar pada `CommunityAccountSettings` / `CommunityCommentAudienceSettings`, seperti di Instagram. Selama aktif, semua post milik pengguna (lama dan baru) tanpa komentar: komentar lama disembunyikan (tidak dihapus) dan jumlah komentar hanya terlihat pemilik. Pengaturan per post tidak diubah, jadi saat saklar dimatikan setiap post kembali ke pengaturannya sendiri.
* Selama saklar aktif: "Izinkan komentar dari" terkunci, baris composer menampilkan "Dimatikan di pengaturan", menu titik tiga tidak punya aksi komentar, dan kolom balasan pemilik menyarankan menyalakan lagi dari pengaturan.
* Feed dan detail milik pemilik langsung ikut berubah tanpa muat ulang lewat `CommentSettingsRepository.watchCommentSettings()`. Saat saklar dimatikan, post pemilik di layar dimuat ulang.
* **API baru:** `CommentSettings` (`audience`, `allOff`, `allOffAvailable`), interface `CommentSettingsRepository` (`getCommentSettings`, `setAllCommentsOff`, `watchCommentSettings`; diimplementasikan `FeedRepositoryImpl`), `Post.commentsOffByAccount`, `CommunityPostDetails.commentsOffByAccount`, `CommunityComposeCommentAudienceDetails.lockedByAccount`, dan field `allOff`, `allOffSupported`, `allOffTitle`, `allOffHint`, `allOffNote`, `onAllOffChanged` di `CommunityCommentAudienceSettingDetails` (semua punya nilai bawaan).
* Error `invalid_comment_setting` dipetakan di `CommunityErrorText.errorMessage`.

## 1.32.0

Tidak butuh migrasi server. Tidak ada perubahan signature pada API publik, tetapi host yang mengisi builder `commentAudienceSheet` perlu menyesuaikan tampilannya (lihat di bawah).

* **Pilihan "Siapa yang bisa berkomentar" kini dialog, bukan bottom sheet:** menu titik tiga post ("Atur siapa yang bisa berkomentar") dan baris composer membuka `showCommentAudienceDialog`, sama seperti dialog edit dan laporan. Bawaannya `CommunityCommentAudienceDialog` (`AlertDialog` dengan pilihan radio dan tombol Batal).
* Builder `commentAudienceSheet` tetap dipakai, tetapi kini mengembalikan seluruh dialog. Builder host yang dulu hanya mengisi isi lembar perlu membungkusnya dengan bingkai dialog sendiri.
* `showCommentAudienceSheet` deprecated dan meneruskan ke `showCommentAudienceDialog`. `CommunityCommentAudienceSheet` tetap tersedia untuk host yang ingin menampilkannya sendiri.

## 1.31.0

Butuh server migrasi `0169` untuk kontrol komentar. Di server lama pilihan audiens tidak tampil, menu pemilik tidak punya aksi komentar, dan semua post tetap bisa dikomentari. Tidak ada breaking change pada API publik, kecuali satu nilai enum baru `CommunitySettingsArea.commentAudience` (`switch` exhaustive milik host perlu satu cabang baru).

* **Kontrol komentar ala Instagram:** pemilik post bisa mematikan komentar atau membatasi siapa yang boleh berkomentar. Pilihan `CommentAudience`: `everyone`, `following`, `followers`, `followingAndFollowers`, dan `off` (hanya per post).
  * Composer: baris "Siapa yang bisa berkomentar" dengan nilai awal dari pengaturan akun. Pilihan yang tidak diubah tidak dikirim, sehingga server memakai pengaturan akun.
  * Menu titik tiga milik pemilik: "Matikan komentar" / "Nyalakan komentar" (menyalakan lagi memakai "Semua orang") dan "Atur siapa yang bisa berkomentar". `PostCard` menerima `onCommentAudience`; `CommunityFeedList` dan `CommunityPostDetail` mengisinya sendiri.
  * Pengaturan akun "Izinkan komentar dari" di `CommunityAccountSettings` (bagian Komentar), juga sebagai widget `CommunityCommentAudienceSettings`. Tidak mengubah post yang sudah terbit.
  * Saat `Post.canComment` false: tombol Balas hilang, kolom balasan diganti teks penjelasan ("Komentar dinonaktifkan", "Hanya pengikut @nama yang bisa berkomentar"). Saat komentar mati, tombol komentar nonaktif, jumlah komentar disembunyikan dari bukan pemilik, dan komentar inline tidak dimuat.
* **Model `Post`:** `canComment` (bawaan `true`), `commentAudience` (hanya terisi untuk pemilik), `commentRestriction`, getter `commentsOff` dan `commentCountHidden`. `PostUpdated` mendapat `commentsOff` (null bila server lama).
* **Repository:** interface baru `CommentControlRepository` (diimplementasikan `FeedRepositoryImpl`): `createPost(..., commentAudience:)`, `getCommentAudience`, `setCommentAudience`, dan `setPostCommentAudience` (RPC `get_comment_settings`, `set_comment_audience`, `set_post_comment_audience`, parameter `p_comment_audience` di `create_post`). `FeedRepository` tidak berubah, jadi fake dan implementasi milik host tetap jalan; fitur tersembunyi bila repository host tidak mengimplementasikan interface ini.
* **Error:** `comments_off`, `comments_restricted`, dan `invalid_comment_audience` dipetakan di `CommunityErrorText.errorMessage` (ID/EN). Setelah `comments_off` atau `comments_restricted` dari server, post di layar langsung ditandai tidak bisa dikomentari.
* **Realtime:** saat pemilik mematikan komentar, kartu post orang lain ikut menyembunyikan komentar dan jumlahnya. Saat dinyalakan lagi, post dimuat ulang.
* **Builder baru:** `composeCommentAudience` (`CommunityComposeCommentAudienceDetails`), `commentAudienceSheet` (`CommunityCommentAudienceSheetDetails`), dan `commentRestriction` (`CommunityCommentRestrictionDetails`) di `CommunityFeedBuilders`; `commentAudience` (`CommunityCommentAudienceSettingDetails`) di `CommunitySettingsBuilders`. `CommunityPostDetails` mendapat `onToggleCommentsOff`, `onChangeCommentAudience`, `canComment`, `commentsOff`, dan `commentCountHidden`. Helper publik: `showCommentAudienceSheet`, `commentAudienceLabel`, `commentRestrictionMessage`, `CommentRestrictionNotice`, `CommunityCommentAudienceSheet`, `CommunityComposeCommentAudience`.
* `CommunityPostComments` menerima `post` agar komentar inline langsung tahu aturan komentarnya.

## 1.30.0

Tidak butuh migrasi server. **Breaking:** library kini memakai `package:material_ui` (Flutter >= 3.47.0), bukan `package:flutter/material.dart` yang sudah deprecated.

* **Migrasi ke `material_ui`:** semua widget, tema (`CommunityStyle`, `CommunityTheme` sebagai `ThemeExtension`), dan API publik yang menerima `ThemeData`, `InputDecoration`, atau tipe Material lain kini memakai tipe dari `material_ui`. Host harus ikut pindah ke `material_ui`; mencampur keduanya membuat tipe tidak cocok dan widget tidak mendapat tema host.
* **`communityLocalizationsDelegates`:** daftar delegate baru berisi `CommunityLocalizations.localizationsDelegates` ditambah `GlobalMaterialLocalizations.delegates` dari `material_ui`. Delegate hasil `gen-l10n` masih menyediakan `MaterialLocalizations` versi lama, sehingga tanpa daftar ini widget `material_ui` gagal dengan "No MaterialLocalizations found" untuk locale `id`. Pakai `communityLocalizationsDelegates` sebagai pengganti `CommunityLocalizations.localizationsDelegates` di `MaterialApp`.
* **Dev dependency:** `analyzer ^14.3.0`, `freezed ^4.0.3`, `drift_dev ^2.35.3`, `build_runner ^2.17.1` agar `pub get` berhasil di Flutter 3.50. Kode generated dibuat ulang.

## 1.29.0

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Callback `onThreadTap`:** `CommunityCallbacks`, `RendezvousCommunity.initialize`, dan `RendezvousCommunity.create` menerima `onThreadTap(context, postId, rootCommentId)`. "Lanjutkan thread →" dan `CommunityNavigator.openPost(rootCommentId: ...)` memanggilnya, jadi host bisa membuka thread di halamannya sendiri (header, panel, dan tombol kembali milik host). Tanpa callback, perilaku lama tetap: `CommunityPostDetail(rootCommentId)` dibuka di route bawaan. `onPostTap` tidak berubah dan tetap hanya untuk detail post biasa.
* **`CommunityThreadHeaderDetails.isThread`:** builder `threadHeader` kini tahu header sedang tampil di tampilan thread (`rootCommentId`). Di tampilan itu komentar tidak bisa diurutkan, sehingga host bisa memilih judul sendiri tanpa menebak dari `fallback`. Bawaan `false`, jadi pembuat `CommunityThreadHeaderDetails` yang sudah ada tidak perlu berubah.

## 1.28.0

Butuh server migrasi `0160`–`0164` untuk fitur Berbagi Trade. Di server lama `get_trade_share_status` gagal dimuat, fitur dianggap mati, dan semua UI-nya tetap tersembunyi. Tidak ada breaking change pada API publik, kecuali dua nilai enum baru di `NotificationType`.

* **Berbagi Trade (modul `trade_share`):** trader yang disetujui Kepatuhan membagikan order yang sudah match ke pelanggannya. Hanya informasi, tidak ada tombol "ikuti order" dan tidak ada order otomatis.
  * `CommunityTradeSharePage` / `CommunityTradeShareSettings`: daftar syarat beserta alasannya, pilih rekening (hanya yang `active`), tampilkan harga dan lot (bawaan aktif, terkunci bila Kepatuhan memaksa sembunyi), jeda dalam batas server, mode langganan Otomatis / Perlu persetujuan, pratinjau notifikasi langsung, S&K yang wajib disetujui (`p_terms_document_id`), status pengajuan (menunggu, aktif, dijeda, ditangguhkan, ditolak, dicabut, dihentikan) dengan alasan dan masa tunggu, serta Jeda, Lanjutkan, dan Berhenti membagikan. Perubahan rekening, harga, atau lot meminta konfirmasi saat server menjawab `confirmation_required`, lalu dikirim ulang dengan `p_confirm: true`.
  * Profil trader di `CommunityUserProfile`: tanda **Membagikan trade** dan lonceng **Notifikasi trade** (`CommunityTradeShareProfileBar`, juga untuk header kustom) dengan status berlangganan, menunggu persetujuan, dibisukan, dan tidak tersedia beserta alasannya. Langganan pertama menampilkan pernyataan risiko (`p_risk_document_id`). Bisukan, aktifkan, berhenti berlangganan, dan batalkan permintaan.
  * `CommunityTradeSubscriptionsPage` (langganan saya, bisukan, berhenti, tautan aktivitas), `CommunityTradeSubscribersPage` (trader: setujui/tolak permintaan, keluarkan pelanggan), `CommunityTradeActivityFeedPage` (aktivitas berhalaman dengan cursor), dan `CommunityTradeActivityPage` (detail dengan disclaimer dan tombol **Buka $KODE** yang memanggil `onStockTap`). Versi tanpa `Scaffold`: `CommunityTradeShareSettings`, `CommunityTradeSubscriptions`, `CommunityTradeSubscribers`, `CommunityTradeActivityFeed`, `CommunityTradeActivityDetail`. Pembuka route: `openCommunityTradeShare`, `openCommunityTradeSubscriptions`, `openCommunityTradeSubscribers`, `openCommunityTradeActivityFeed`, `openCommunityTradeActivity`.
  * Data: `TradeShareRepository` (RPC `get_trade_share_status`, `submit_trade_share_application`, `update_trade_share_settings`, `pause/resume/withdraw_trade_share`, `get_trade_share_profile`, `request/cancel/mute_trade_subscription`, `my_trade_subscriptions`, `my_trade_subscribers`, `decide_trade_subscription`, `remove_trade_subscriber`, `trade_activity_feed`, `trade_activity_detail`) dan entitas `TradeShareStatus`, `TradeShareEligibility`, `TradeShareProfile`, `TradeSubscription`, `TradeSubscriptionEntry`, `TradeSubscriberEntry`, `TradeActivity`.
* **Tombol darurat dari server:** `CommunityTradeShare` (`RendezvousCommunity.instance.tradeShare`) menyimpan status fitur 5 menit, memuat ulang saat aplikasi kembali ke depan, dan mengosongkannya saat ganti user atau logout. Saat `enabled` false, menu yang dibungkus `CommunityTradeShareGate`, lonceng profil, filter Trade, preferensi notifikasi trade, dan halaman fitur ini tersembunyi tanpa rilis ulang aplikasi. Scope baru `CommunityTradeShareScope` + `CommunityTradeShareDependencies` (fallback `RendezvousCommunity.instance`), jadi `CommunityDependencies` tidak berubah.
* **Notifikasi trade:** jenis baru `NotificationType.tradeActivity` (`trade_activity`, teks server `text.id`/`text.en`) dan `NotificationType.tradeShare` (`trade_share`, teks per `action`). Ketuk membuka detail aktivitas, daftar permintaan langganan, profil trader, atau pengaturan. Pusat notifikasi mendapat filter **Semua / Trade**. Preferensi `trade_activity` ("Aktivitas trade") dan `trade_share` ("Berbagi trade") berlabel di `CommunityNotificationSettings`. **Breaking kecil:** `switch` exhaustive milik host atas `NotificationType` perlu dua cabang baru.
* **Push:** `openCommunityPush` membuka `trade_activity` dan `trade_share`. Push trade milik nasabah sendiri `olt.trade.matched` (`screen: /trade-list`) tetap push OLT lewat `isOltPush` / `onOltNotificationTap`. `CommunityPushMessage` mendapat `activityId`, `traderId`, `action`, `screen`, dan `isTrade`.
* **Builder `tradeShare`:** set baru `CommunityTradeShareBuilders` (`CommunityBuilders(tradeShare: ...)`, `CommunityTradeShareBuildersScope`) dengan 12 slot: `statusCard`, `checkRow`, `preview`, `profileBar`, `subscriptionTile`, `subscriberTile`, `activityTile` (di `CommunityTradeActivityFeed` dan untuk item `trade_activity` di `CommunityNotificationList`, dibedakan lewat `placement`), `activityDetail`, `loading`, `empty`, `error` (dengan `area`), dan `unavailable`. Details: `CommunityTradeShareStatusDetails`, `CommunityTradeShareCheckDetails`, `CommunityTradeSharePreviewDetails`, `CommunityTradeProfileBarDetails`, `CommunityTradeSubscriptionTileDetails`, `CommunityTradeSubscriberTileDetails`, `CommunityTradeActivityTileDetails`, `CommunityTradeActivityViewDetails`, `CommunityTradeLoadingDetails`, `CommunityTradeEmptyDetails`, `CommunityTradeErrorDetails`, `CommunityTradeUnavailableDetails`. Slot yang tidak diisi memakai tampilan bawaan. Host yang membuat `CommunityBuilders` sendiri tidak perlu berubah (field baru punya nilai bawaan).
* **Ikon:** `CommunityIcons` mendapat `tradeShare`, `tradeBell`, `tradeBellActive`, `tradeBellMuted`, dan `tradePending` (36 field).
* **Dokumen hukum:** dokumen `trade_share_terms` dan `trade_share_risk` tidak ikut daftar dokumen hukum umum, karena tampil di alur Berbagi Trade.
* Logger baru `RendezvousCommunity.TradeShare`.

## 1.27.0

Tidak butuh migrasi server. Tidak ada breaking change pada API publik.

* **Urutan komentar di halaman detail post:** `CommunityPostDetail` kini memakai header urutan yang sama dengan komentar inline: judul "Komentar" dan pilihan "Disarankan" / "Terbaru", lewat builder `commentSort`. Urutan bawaan halaman detail berubah dari kronologis menjadi "Disarankan", sama seperti komentar inline. Builder `threadHeader` tetap bisa menggantinya. Halaman lanjutan thread (`rootCommentId`), post tanpa komentar, dan server yang belum mendukung urutan tetap memakai header lama "Komentar (n)" dengan urutan kronologis.
* **Image viewer bisa ditutup dengan klik area gelap:** klik di luar gambar menutup viewer, seperti WhatsApp. Klik pada gambar, geser, zoom, tombol navigasi, dan toolbar tidak terpengaruh.
* **Popup menu image viewer mengikuti tema:** posisi menu "Lainnya" dan menu reaksi tidak lagi dipaksa `PopupMenuPosition.under`, jadi mengikuti `PopupMenuThemeData.position` milik app.

## 1.26.1

Tidak butuh migrasi server. Data lama di server dan tampilan tidak diubah.

* **Mention selalu disimpan huruf kecil:** `@HIDAYAT2` yang diketik manual kini terkirim sebagai `@hidayat2`. Normalisasi dilakukan di repository bawaan tepat sebelum memanggil server, jadi pemanggil dari luar library (misalnya `ChatExtrasRepository.sharePost(body:)` dari app) juga tercakup: buat/edit post, simpan draf, buat/balas/edit komentar, kirim/balas/edit pesan chat, bagikan post ke chat, kartu saham dengan pesan, pesan Chat CS, serta deskripsi dan pesan pengaduan tamu. Cubit bawaan juga menormalkan teks sebelum menampilkan pesan lokal, sehingga tidak ada kedipan huruf besar.
* Fungsi publik baru `lowercaseMentions(text)`: hanya token mention yang diubah; cashtag (`$BBCA`), hashtag, URL (termasuk `@` di dalam URL), email (`CS@OLT.CO.ID`), dan teks lain tetap apa adanya. Repository milik host bisa memakainya agar perilakunya sama.

## 1.26.0

Tidak butuh migrasi server. Tidak ada breaking change: field baru di `CommunityStyle` punya nilai bawaan.

* **Popup menu seragam dengan app:** semua popup menu library (menu pesan, header room, info grup, profil, post, komentar, urutan komentar, header CS, image viewer) memakai helper baru `communityMenuItem`: tinggi item `CommunityStyle.menuItemHeight` (bawaan 36, sebelumnya 48), ikon `menuIconSize` (bawaan 17) berwarna `textSecondary`, jarak ikon ke label 10, label 12 berwarna `textPrimary`. Item tanpa ikon, misalnya pilihan urutan komentar, juga setinggi `menuItemHeight`. Item yang sebelumnya hanya teks kini punya ikon.
* **Warna bahaya:** `CommunityStyle.danger` (bawaan `#D92D20`, `CommunityStyle.fallback` memakai `colorScheme.error`) untuk ikon dan label item hapus, blokir, keluar, hapus grup, hapus foto grup, dan akhiri chat CS.
* **Ikon aksi bisa diganti:** `CommunityStyle.icons` (`CommunityIcons`, 31 field `IconData` dengan bawaan ikon Material yang dipakai sebelumnya) dipakai menu dan tombol aksi: hover dan bottom sheet aksi pesan, sheet aksi daftar chat, info grup, image viewer, post, komentar, profil, header CS, draf, permintaan pesan, notifikasi, unduh transkrip CS, dan salin tautan. App bisa mengisinya dengan FluentIcons tanpa library bergantung ke paket ikon itu. Contoh di `doc/integration.md`.
* Bottom sheet aksi pesan di mobile tetap memakai baris setinggi target sentuh. Hanya popup menu desktop yang setinggi 36.

## 1.25.4

Butuh migrasi server `0159` agar tiket benar-benar ditutup. Dengan server lama, tampilan tetap menunjukkan status Ditutup, tetapi tiket di server masih terbuka.

* **Mengakhiri pengaduan tamu menutup tiket:** setelah tamu menekan "Akhiri pengaduan", header menampilkan status Ditutup, bukan lagi status antrean. Server `0159` menutup tiket seperti nasabah yang menutup tiketnya sendiri: tiket keluar dari antrean CS, CS yang memegangnya dilepas, dan pesan sistem "tiket ditutup" muncul.
* **Breaking untuk repository tamu milik host:** `GuestSupportRepository.end(token)` kini mengembalikan `Future<SupportTicket?>`, yaitu tiket terbaru dari server, atau `null` bila server belum mengirimnya. Bila hasilnya `null`, `GuestSupportCubit` menandai tiket yang sedang tampil sebagai `closed`. Hal yang sama berlaku bila sesi ternyata sudah kedaluwarsa saat diakhiri.

## 1.25.3

Tidak butuh migrasi server.

* **Ikon menu pesan seragam:** menu aksi pesan (menu hover desktop dan bottom sheet) kini memakai satu keluarga ikon Material Outlined: `reply_outlined`, `copy_outlined`, `edit_outlined`, `info_outlined`, `delete_outlined`, `flag_outlined`. Sebelumnya ikon Hapus dan Info memakai set lama (`delete_outline`, `info_outline`) yang bentuk dan tebal garisnya berbeda.
* **Ikon hapus sama di semua tempat:** `Icons.delete_outline` diganti `Icons.delete_outlined` di menu post, draf, daftar chat (sembunyikan chat), banding, dan banner room tertutup.

## 1.25.2

Tidak butuh migrasi server. Migrasi server `0158` disarankan: badge CS hanya menghitung pesan yang tampil ke nasabah (tidak termasuk pesan yang disembunyikan moderasi atau dari pengirim yang diblokir).

* **Badge CS tidak tertinggal di tiket tertutup:** bila tiket terakhir sudah tertutup dan `SupportHome.unreadCount` lebih dari 0, panel CS membuka percakapan, bukan pemilih topik, sehingga room ditandai dibaca dan badge hilang. Tombol "Buat tiket baru" tetap tersedia. Panel yang dibuka dengan `topic` (bantuan kontekstual) tetap langsung membuat tiket baru.

## 1.25.1

Lanjutan 1.25.0. Tidak butuh migrasi server. Migrasi server `0157` opsional: perangkat lain milik pengguna ikut membuang room setelah ia keluar.

* **Room yang ditinggalkan langsung hilang:** setelah `leaveRoom`, `hideRoom`, dan `deleteGroup` berhasil, repository bawaan langsung memancarkan `RoomRemoval` lokal di `watchRoomRemovals()` tanpa menunggu realtime. Daftar chat membuang room itu, dan room yang sedang terbuka ditutup. Alasan baru: `RoomRemovalReason.left`, dengan pesan "Anda sudah keluar dari chat ini.". Server `0157` juga mengirim `room_removed` dengan alasan `left` ke sesi lain pengguna yang sama.
* **Room yang sudah tidak bisa diakses:** bila room gagal dimuat karena pengguna bukan anggota lagi (`not_member` atau `forbidden`), room ditutup dengan alasan `left`, bukan menampilkan error. `onClosed` dipanggil sehingga host bisa menutup halaman. Room CS dan room dengan `repository` sendiri tidak terpengaruh. Bisa diatur lewat `CommunityChatRoom(closeOnAccessLoss: ...)`.
* **Selalu ada jalan kembali:** tampilan error dan room tertutup menampilkan header room (bila ada) dan tombol kembali bila halaman bisa di-pop dan tidak punya `AppBar`.
* **`onRoomTap` boleh async:** `CommunityRoomTapCallback` kini `FutureOr<void> Function(BuildContext, String)`, kompatibel dengan callback lama. Daftar chat menunggu callback selesai lalu memuat ulang daftar, sama seperti jalur bawaan.
* **Halaman room bawaan menutup dirinya sendiri:** `CommunityNavigator.pushRoom(context, roomId)` (dipakai `openRoom` dan daftar chat) membuka room dan menghapus route-nya saat room ditutup, termasuk ketika keluar dari halaman Info grup.
* Header room tidak lagi menutup halaman sendiri setelah "Keluar"; penutupan lewat alur room tertutup di atas.

## 1.25.0

Butuh migrasi server `0154` (hapus chat, hapus grup, edit pesan) dan `0155` (komentar dihapus tanpa jejak). Room CS tetap terkunci di server: tidak bisa dihapus, disembunyikan, dikosongkan, ditinggalkan, maupun diedit.

* **Breaking untuk repository chat milik host:** `ChatRepository` mendapat `hideRoom(roomId)`, `deleteGroup(roomId)`, `editMessage(messageId, body)` (mengembalikan `ChatMessage` terbaru), dan `watchRoomRemovals()` (`Stream<RoomRemoval>`). Implementasi sendiri wajib menambahkannya. `SupportChatRepository` dan repository transkrip CS menolak ketiga aksi dengan error yang sama seperti `deleteMessage`.
* **Hapus chat untuk saya:**
  * Tile room bawaan membuka menu lewat klik kanan (desktop/web) dan tekan lama (mobile).
  * `CommunityRoomTileDetails` mendapat `onHide`, `onLeave`, `onDeleteGroup`, `onShowActions`, dan `hasActions`. Callback hanya terisi bila diizinkan: CS tanpa aksi, DM hanya Hapus chat, room saham Hapus chat dan Keluar, grup Hapus chat dan Keluar, ditambah Hapus grup khusus owner. Getter baru di `ChatRoom`: `canHide`, `canLeave`, `canDeleteGroup`.
  * Slot builder baru `CommunityChatBuilders.roomActions` (`CommunityRoomActionsDetails`, `CommunityRoomAction`, `CommunityRoomActionKind`) untuk mengganti tampilan menu.
  * Header room mendapat "Hapus chat" (`CommunityRoomHeaderDetails.onHide`).
  * Room langsung hilang dari daftar (optimistic) dan kembali bila server menolak. Room muncul lagi saat ada pesan baru, dengan riwayat lama tetap kosong.
* **Hapus grup:** tombol "Hapus grup" di halaman Info grup khusus owner (`CommunityGroupInfoPageDetails.onDeleteGroup`, `deleteGroupLabel`). Grup hilang dari daftar semua anggota lewat realtime.
* **Room ditutup:** room yang sedang terbuka lalu dihapus (dari perangkat lain) atau dibubarkan pemiliknya ditutup dengan pesan "Chat ini sudah dihapus dari daftar Anda." atau "{nama} menghapus grup ini.". `CommunityChatRoom(onClosed: ...)` dipanggil saat itu. Daftar chat bawaan menutup halaman room yang dibukanya sendiri. `ChatRoomState` mendapat `closed` (`RoomRemovalReason`), `closedBy`, dan `roomClosed`.
* **Edit pesan:**
  * Menu pesan menampilkan "Edit" hanya untuk pesan teks milik sendiri tanpa lampiran dalam batas waktu edit (setelan yang sama dengan edit komentar). Tidak pernah tampil di chat CS.
  * Composer masuk mode edit: banner "Mengedit pesan" dengan tombol batal, Esc membatalkan, dan teks lama terisi. Simpanan tampil langsung dan dikembalikan bila server menolak, lalu error ditampilkan.
  * Pesan yang diedit memakai label "(diedit)". `CommunityMessageDetails` mendapat `onEdit`, `edited`, dan `editedLabel`. `CommunityComposerDetails` mendapat `editing`, `editingLabel`, `isEditing`, dan `onCancelEdit`. `ChatRoomCubit` mendapat `startEditing`, `cancelEditing`, `saveEdit`, dan `ChatRoomState.canEdit`.
  * Preview daftar chat ikut berubah bila yang diedit pesan terakhir.
* **Komentar Stream tanpa jejak:** komentar yang dihapus dikeluarkan dari state, tidak lagi ditandai `isDeleted`. Balasannya naik ke induk terdekat, atau menjadi komentar tingkat atas bila tidak ada induk, sama dengan server. Tile bawaan tidak lagi merender placeholder `commentDeleted`. Field `ThreadComment.isDeleted` tetap ada supaya kompatibel, dan baris terhapus dari server lama juga tidak sampai ke UI.
* **Analitik:** event baru `hide_room`, `delete_group`, dan `edit_message` (`room_id`, `type`).
* **Error baru:** `cannot_hide_support`, `not_group`, `support_message_locked`, `not_editable`, dan `edit_window_closed`.

## 1.24.0

Butuh migrasi server `0149`–`0152` untuk tab filter dan indeks. Dengan server lama, tab filter memakai tab bawaan Terbaru/Teratas/Grafik & Media dan indeks tidak terdaftar. Semua widget lama tetap jalan.

* **Tab filter Stream dari server:** `FeedFilter` (`key`, `labelEn`, `labelId`, `sort`, `content`, `icon`, `position`, `label(locale)`, `matches(post)`) dan `FeedFilterRepository.getFeedFilters()` dari `get_feed_filters`. Hasilnya di-cache 5 menit, atau ambil lewat `CommunityFeedFilters.load(context)`. Tab bisa ditambah atau diurutkan dari Hub tanpa rilis aplikasi. Bawaannya Terbaru, Teratas, Grafik & Media, dan Polling.
* `CommunityFeedList(filter: 'polls')` dan `CommunityStreamFeed(filter: ...)` memakai filter server. Filter menang bila `sort`/`mediaOnly` juga diisi, filter ikut kunci feed, dan analitik `feed_open` mengirim `filter`. `CommunityStreamFeed(showFilterTabs: true, onFilterChanged: ...)` menampilkan tab bawaan. Untuk bar tab sendiri ada `CommunityFeedFilterTabs` dengan slot builder `CommunityFeedBuilders.feedFilterTabs` (`CommunityFeedFilterTabsDetails`).
* **Perilaku filter:**
  * Halaman pertama feed berfilter tidak di-cache.
  * Post baru realtime hanya menambah tombol "post baru" bila cocok dengan isi filter: `media` dari lampiran, `poll` dicek lewat `getPost`, isi lain yang belum dikenal tetap menampilkan tombolnya. Filter `top` tidak menampilkannya.
  * Post sendiri hanya disisipkan bila cocok.
* **Breaking untuk repository feed milik host:** `FeedQueryRepository.queryFeed` mendapat parameter `String? filter`. Repository bawaan mengirim `p_filter`. Di server lama, filter yang dikenal diturunkan ke `p_sort`/`p_media_only`, dan filter lain memakai feed terbaru tanpa filter (dicatat di log).
* **Indeks:**
  * `MarketInstrument`, `MarketInstrumentDirectory`, dan `CommunityInstruments.of(context)` memuat `get_market_instruments` sekali dan menyegarkannya tiap 10 menit.
  * Direktori menyediakan `canonical(code)` (alias, mis. `$COMPOSITE`, ke `IHSG`), `find`, `isIndex`, dan `search`.
  * `isStockCodeFormat`, `isPlainStockCode`, dan `normalizeStockCode` membantu host memeriksa kode.
* **Kode berstrip:**
  * `$SRI-KEHATI` dan `$IDXSMC-LIQ` kini dikenali di `SocialText`, `extractCashtags(resolve: ...)`, `parseSocialText(resolveCashtag: ...)`, saran composer, kartu saham chat, dan analitik.
  * Kode berstrip yang tidak terdaftar jatuh ke bagian sebelum strip, jadi `$BBCA-nya` tetap `$BBCA`.
  * Alias membuka kode utama.
* **`CommunityIndexFeed(indexCode: ...)`:** stream indeks bergaya sama dengan `CommunityStockFeed`.
  * Header menampilkan label "Indeks", nama, deskripsi, alias, tombol Pantau, dan Diskusi. Tombol Diskusi terkunci "Room ditutup" bila room ditutup dari Hub.
  * Komposer langsung menandai indeks.
  * Menerima `builders`, `filter`, dan `scrollController`. Slot builder header: `CommunityFeedBuilders.indexHeader` (`CommunityIndexHeaderDetails`).
* **`CommunityIndexList`:** daftar indeks dengan jumlah post hari ini dan persentase bullish. Slot builder baris: `CommunityFeedBuilders.indexTile` (`CommunityIndexTileDetails`), dengan `onOpen` opsional.
* **Navigasi:**
  * `CommunityNavigator.openIndex` dan callback baru `onIndexTap` di `RendezvousCommunity.initialize`/`create` dan `CommunityCallbacks`. Tanpa `onIndexTap`, library jatuh ke `onStockTap`, lalu ke halaman bawaan.
  * `openStock` mengarahkan kode indeks ke `openIndex`.
* **Saran `$` di composer:** indeks yang cocok tampil lebih dulu dengan label "Indeks", lalu hasil `stockSearch` host tanpa duplikat alias. `StockSuggestion` mendapat field `kind` (`MarketInstrumentKind?`).
* **Teks:**
  * Teks "saham" yang juga berlaku untuk indeks kini netral, mis. "Kode saham atau indeks tidak valid", tab "Saham & Indeks", dan "Ringkasan pantauan".
  * Error baru: `room_disabled` (room ditutup) dan `invalid_filter` (tab tidak tersedia).
* **Pantau lewat alias:** `CommunityStockFeed` memakai kode utama dari server untuk pantau, berhenti pantau, dan bergabung ke room, jadi alias seperti `$JCI` tidak meninggalkan pantauan yatim.

## 1.23.0

Tidak butuh migrasi server.

* **`scrollController` opsional untuk daftar post:** `CommunityFeedList`, `CommunityStreamFeed` (diteruskan ke daftar tab yang aktif, termasuk setelah pindah tab), dan `CommunityBookmarks` kini menerima `ScrollController? scrollController`. Controller dipasang ke `ListView` vertikal daftar post, sehingga host bisa membuat tombol "kembali ke atas" atau membaca posisi gulir tanpa bergantung pada `ScrollNotification` dan susunan widget internal. Memuat halaman berikutnya saat mendekati akhir dan tombol "post baru" tetap bekerja dengan controller dari host.
* Controller dari host tidak pernah di-dispose oleh library; host tetap pemiliknya. Mengganti controller (atau beralih antara controller host dan bawaan) memindahkan listener ke controller baru. Saat daftar masih memuat, galat, atau kosong, controller bisa belum punya client.
* Tanpa parameter ini perilakunya sama seperti sebelumnya.

## 1.22.0

Tidak butuh migrasi server.

* **Mention huruf kecil:** memilih saran akun di `CommunityComposerField` kini menyisipkan `@username` dalam huruf kecil, dan mention di `SocialText` (postingan, komentar, bio) serta gelembung chat ditampilkan dalam huruf kecil. Teks yang tersimpan tidak diubah, dan membuka profil tetap bekerja karena server mencocokkan username tanpa membedakan huruf besar kecil.
* **Handle @username huruf kecil di semua widget:** profil, kartu postingan, nama pengguna dengan username, hasil pencarian, daftar pengikut, info dan anggota grup, buat grup, header chat langsung, kutipan balasan chat, judul halaman profil dan daftar pengikut, serta saran mention kini menampilkan `@username` dalam huruf kecil. Host bisa memakai `UserSummary.handle` atau `communityHandle(username)` untuk hal yang sama. Data username tidak diubah.
* **`CommunityFollowList(kinds: ...)`:** menentukan daftar yang ditampilkan. Satu jenis saja, misalnya `[FollowListKind.followers]`, menampilkan daftar itu tanpa tab; `initialKind` di luar `kinds` jatuh ke jenis pertama. `CommunityNavigator.openFollowList` menerima `kinds` yang sama.
* **Akun resmi:** header profil bawaan tidak menampilkan angka Mengikuti, angka Pengikut membuka daftar pengikut saja, dan `CommunityProfileDetails.onOpenFollowing` bernilai null.

## 1.21.0

Butuh migrasi server `0148` untuk daftarnya; dengan server lama halaman daftar menampilkan pesan galat dan profil tetap seperti biasa.

* **Daftar pengikut dan yang diikuti:** angka Pengikut dan Mengikuti di `CommunityUserProfile` kini bisa diketuk dan membuka halaman daftar dengan tab Pengikut dan Mengikuti (`CommunityNavigator.openFollowList`, widget `CommunityFollowList`). Tiap baris berisi foto, nama, @username, penanda "Mengikuti Anda", serta tombol Ikuti, Ikuti balik, atau Mengikuti; ketuk baris membuka profil. Daftar dimuat per halaman saat digulir.
* `FollowListRepository.followList()` (`FollowListEntry`, `FollowListKind`) diimplementasikan repository bawaan. Repository profil milik host yang tidak mengimplementasikannya tetap jalan; angka profil saja yang tidak bisa diketuk.
* Builder: slot `CommunityProfileBuilders.followListEntry` (`CommunityFollowListEntryDetails`) untuk mengganti tiap baris, dan `CommunityProfileDetails.onOpenFollowers`/`onOpenFollowing` untuk builder `stats` atau `header` milik host.

## 1.20.0

Memakai migrasi server `0147` bila ada; dengan server lama tampilan tidak berubah.

* **Jam ringkasan saham pantauan dari server:** keterangan jenis `watchlist_digest` di `CommunityNotificationSettings` kini mengikuti jam yang diatur Super Admin di Hub (mis. "Setiap hari pukul 06.30 WIB"), juga di `description` untuk builder `notificationType`. Server tanpa `0147` tetap menampilkan 17.05 WIB.
* `NotificationPreferences.watchlistDigestTime` (`String?`, `HH:MM` WIB) dibaca dari `get_notification_prefs`; `null` bila server tidak mengirimnya atau formatnya salah.

## 1.19.0

Tidak butuh migrasi server. Tampilan bawaan tidak berubah bila slot baru tidak diisi.

* **Builder seluruh halaman Info grup:** slot baru `CommunityChatBuilders.groupInfoPage` (`CommunityGroupInfoPageDetails`) untuk menyusun sendiri seluruh isi halaman. `settings` dan `members` adalah daftar widget yang sudah memakai slot `groupSetting` dan `groupMember`, dan bisa ditaruh di `Column` milik host. Pemilihan foto, dialog edit dan tambah anggota, konfirmasi keluar grup, aturan peran, serta pemblokiran sentuhan saat `busy` tetap di library.

## 1.18.0

Tidak butuh migrasi server. Tampilan bawaan tidak berubah bila slot baru tidak diisi.

* **Builder halaman Info grup:** slot baru di `CommunityChatBuilders`, semuanya ikut terbawa ke dialog dan bottom sheet:
  * `groupEditDialog` (`CommunityGroupEditDetails`) mengganti dialog ubah info grup.
  * `groupAddMembersDialog` (`CommunityGroupAddMembersDetails`) mengganti dialog tambah anggota. Saringan anggota yang sudah ada dan akun resmi tetap di library.
  * `groupMemberActions` (`CommunityGroupMemberActionsDetails`, `CommunityGroupMemberAction`, `CommunityGroupMemberActionKind`) mengganti isi bottom sheet aksi anggota. Konfirmasi aksi tetap di library.
  * `groupSetting` (`CommunityGroupSettingDetails`) mengganti sakelar pengaturan grup.

## 1.17.0

Server: butuh migrasi `0146` (RPC kelola grup, kolom info grup, pesan sistem `group_event`). Di server lama halaman Info grup terbuka, tetapi aksinya gagal.

* **Info grup:** mengetuk header room grup membuka `CommunityGroupInfo` (juga `CommunityNavigator.openGroupInfo`) dengan foto, nama, deskripsi, pengaturan, dan daftar anggota berlabel Pemilik grup/Admin. Owner/admin bisa menambah anggota, menjadikan admin, dan mengeluarkan anggota biasa; hanya owner yang bisa mencabut admin, mengeluarkan admin, dan memindahkan kepemilikan. Semua aksi berbahaya memakai konfirmasi.
* **Info & pengaturan grup:** nama, deskripsi, dan foto grup (foto tampil juga di daftar chat dan header). Pengaturan "Hanya admin yang bisa mengirim pesan" dan "Hanya admin yang bisa mengubah info grup"; anggota biasa di grup hanya-admin melihat pemberitahuan sebagai pengganti kolom ketik.
* **Pesan sistem grup:** `MessageKind.groupEvent` tampil di tengah chat ("Alice menjadikan Bob admin", "Alice mengeluarkan Anda") dalam bahasa aplikasi lewat `GroupEventNotice`/`groupEventText`. Room dan anggota dimuat ulang otomatis saat event masuk; anggota yang dikeluarkan melihat "Anda bukan lagi anggota grup ini.".
* **API:** `GroupRepository` (`RendezvousCommunity.instance.groups`), `GroupEvent`, `ChatRoom.description`/`avatarUrl`/`onlyAdminsSend`/`onlyAdminsEdit`/`canSend`/`canEditGroupInfo`/`isGroupAdmin`. `ChatMessage.isSystem` kini juga benar untuk pesan sistem grup. `CommunityFeatureDependencies` bertambah `groups` (implementasi sendiri perlu menambahkannya).
* **Builder:** slot baru `CommunityChatBuilders.groupEvent`, `groupNotice`, dan `groupMember`.
* **Error:** `group_admins_only`, `group_admins_only_edit`, dan `member_not_found` punya pesan sendiri (id/en).

## 1.16.2

Tidak butuh migrasi server. API publik tidak berubah.

* **`currentUser` ikut berubah setelah edit profil sendiri:** sebelumnya `RendezvousCommunity.currentUser` tetap berisi nama dan foto saat sesi dibuat, karena data user di sesi tidak diperbarui setelah profil disimpan. Kini, setelah nama/bio disimpan atau foto profil diunggah, library mengambil ulang profil (`get_profile`) lalu memperbarui user di sesi aktif tanpa mengganti token. `userChanges` memancarkan user baru. Bila pengambilan ulang gagal, penyimpanan tetap dianggap berhasil dan `currentUser` baru ikut berubah pada pengambilan berikutnya.
* **Refresh token tidak mengembalikan data lama:** auth-bridge menyimpan identitas per token OLT selama `VERIFY_CACHE_TTL` (bawaan 60 detik), sehingga refresh tepat setelah edit bisa mengembalikan nama/foto sebelum diedit. Data hasil edit dipertahankan selama bridge masih mengirim data lama itu; begitu bridge mengirim data lain (misalnya hasil edit atau perubahan dari moderasi), data bridge kembali dipakai.
* **Tampilan yang sedang terbuka ikut berubah:** kartu "Tulis post" di feed, author di composer post, dan avatar di kolom balasan komentar kini mengikuti `userChanges`, jadi langsung memakai nama dan foto baru tanpa dibuka ulang.

## 1.16.1

Tidak butuh migrasi server. Perubahan tampilan saja.

* **Pemilih reaksi chat lebih jelas dan ringkas:** emoji di menu reaksi hover (desktop/web) sebelumnya tampil pudar karena dibungkus item menu nonaktif; kini tampil dengan warna penuh dan memilih emoji langsung menutup menu lalu mengirim reaksi. Ukuran pemilih (menu hover dan lembar aksi pesan) diperkecil: emoji 20 px di sel 36 px (sebelumnya 24 px di sel 48 px).

## 1.16.0

Server: aturan "akun resmi tidak menerima DM" butuh migrasi `0144` (kode error `official_no_dm`). Di server lama perilaku tampilan sudah berlaku, tetapi server belum menolak pesan. Akun yang hanya terverifikasi (`isVerified`) tidak terpengaruh.

* **Status akun resmi:** `UserSummary.isOfficial`, dibaca dari `is_official` di `get_profile` dan `search_profiles` (server `0144`); bila tidak ada, dipakai `OfficialAccounts.isOfficial(id)`. Helper `CommunityOfficialScope.isOfficial(context, user)` menggabungkan keduanya.
* **Profil:** akun resmi tidak punya tombol "Kirim pesan" (`onMessage` null), kecuali dilihat oleh akun itu sendiri. `CommunityProfileDetails.isOfficial` dan `onOfficialContact`. `RendezvousCommunity.initialize(onOfficialContact: (context, user) {...})` (juga `CommunityCallbacks.onOfficialContact`) menampilkan tombol "Hubungi CS" sebagai pengganti tombol pesan; tanpa callback tombolnya disembunyikan.
* **Chat:** room DM lama dengan akun resmi tetap menampilkan riwayat, kolom ketik diganti pemberitahuan "Akun resmi tidak menerima pesan. Hubungi CS untuk bantuan." dengan tombol "Hubungi CS" bila callback diisi. Slot builder baru `CommunityChatBuilders.officialNotice` (`CommunityOfficialNoticeDetails`). Dialog "Grup baru" menyembunyikan akun resmi, dan "Kirim ke chat" tidak menampilkan DM dengan akun resmi.
* **Error:** `official_no_dm` dipetakan ke "Akun resmi tidak menerima pesan langsung. Hubungi CS untuk bantuan." / "Official accounts do not accept direct messages. Contact support for help."

## 1.15.2

Tidak butuh migrasi server. Bawaannya draf tetap aktif; perubahan tampilan hanya: gambar di kartu post kini bisa diketuk untuk dilihat layar penuh.

* **Matikan draf post:** `RendezvousCommunity.initialize(postDrafts: false)` (juga `CommunityCallbacks.postDrafts`). Composer tidak membuat, menyimpan, menyinkronkan, atau memuat draf: tanpa label "Draf tersimpan…", tanpa pemberitahuan batas draf, dan tanpa panggilan RPC draf. `CommunityPostDrafts` tampil kosong. Draf lama tidak dihapus otomatis; `RendezvousCommunity.instance.clearPostDrafts()` (dan `CommunityDrafts.clear()`) menghapus semua draf user di perangkat dan server. Bila server tidak terjangkau, error dilempar dan penghapusan server dicoba lagi saat daftar draf dimuat berikutnya.
* **Pratinjau gambar post:** mengetuk gambar di kartu post bawaan (feed, detail post, profil, hashtag, cari) membuka penampil layar penuh di gambar itu, dengan nama penulis dan waktu post, tanpa tombol balas/reaksi. `CommunityPostDetails.onOpenImage(index)` untuk builder host. `showCommunityImageViewer`, `CommunityImageSaver`, `CommunityImageCopier`, `saveCommunityImage`, dan `copyCommunityImage` kini diekspor.

## 1.15.1

Tidak butuh migrasi server. Bawaannya tidak berubah.

* **Sembunyikan tombol kartu saham:** `RendezvousCommunity.initialize(chatStockCards: false)` (juga `CommunityCallbacks.chatStockCards`) menyembunyikan tombol "Kirim kartu saham" di kolom chat DM, grup, dan room saham, dan `ChatRoomCubit.canSendStockCards` menjadi `false`. Kartu saham yang sudah diterima tetap tampil; "Kirim ke chat", reaksi, dan fitur chat lain tidak terpengaruh.

## 1.15.0

Tidak butuh migrasi server. Semua parameter baru opsional; host yang tidak memakainya tetap mendapat perilaku bawaan, kecuali perbaikan scroll feed di bawah.

* **Pengaturan scroll:** `RendezvousCommunity.initialize(scroll: CommunityScrollSettings(...))` untuk seluruh library, atau `CommunityScrollScope(settings: ..., child: ...)` untuk sebagian layar (scope terdekat didahulukan dan ikut ke halaman yang dibuka library).
  * `behavior`: `ScrollBehavior` untuk daftar dan halaman library (feed, profil, detail post, daftar dan room chat, notifikasi, cari, trending, chat CS, riwayat tiket, Pusat Bantuan, pengaturan, pengaduan tamu). `CommunityMouseDragScrollBehavior` membuat daftar bisa digeser dengan mouse di desktop, selain roda mouse dan touchpad.
  * `pullToRefresh: false` mematikan tarik-untuk-muat-ulang beserta indikatornya di semua daftar library.
* **Perbaikan scroll feed di layar lebar:** area scroll feed (Stream, feed saham, hashtag, profil) kini selebar halaman, sehingga roda mouse juga bekerja saat kursor di margin kiri/kanan kolom konten. Lebar kolom konten tetap 720 px.

## 1.14.0

Server: bagian halaman Stream butuh migrasi `0143`. Semua API baru opsional; host yang tidak memakainya tidak perlu mengubah apa pun. Sedikit perubahan tampilan bawaan: kartu "Apa pendapat Anda…" kini punya tombol cepat, kartu feed menampilkan pratinjau komentar teratas, dan kolom composer post mengikuti `typography.body`.

* **Sumber feed baru:** `FeedScope.stocks(codes)` (gabungan watchlist, tanpa duplikat), `FeedScope.official()` (akun resmi/riset), dan `FeedScope.forYou()` (rekomendasi: suka + komentar dengan bobot akun dan akun yang diikuti, meluruh menurut umur; kembali ke Terbaru bila belum ada peringkat). Host yang melakukan `switch` lengkap pada `FeedScope` perlu menambah tiga kasus ini.
* **Urutan dan filter feed:** `CommunityFeedList(sort: CommunityFeedSort.top, mediaOnly: true)` untuk tab "Terbaru / Teratas / Grafik & media", juga di `CommunityStreamFeed`. Repository: `FeedQueryRepository.queryFeed` (diimplementasikan `FeedRepositoryImpl`). Di server lama urutan Teratas diabaikan, Untuk Anda menjadi Terbaru, dan media disaring di aplikasi.
* **Akun untuk diikuti:** `CommunitySuggestedUsers` dengan builder `suggestedUser` dan `suggestedFollowButton`; `SuggestedUsersRepository.suggestedUsers({limit})` → `SuggestedUser` (`user`, `mutualCount`, `followerCount`, `isOfficial`). Diurutkan dari teman yang mengikuti, akun resmi, lalu penulis aktif; tanpa diri sendiri, akun yang sudah diikuti, diblokir, di-mute, staf, tamu, atau yang di-ban.
* **Mood pasar:** `CommunityMarketSentiment` dengan builder `marketSentiment`; `TrendingInsightsRepository.marketSentiment({window})` → `SentimentBreakdown` (termasuk `posts`). Fungsi `marketMood(breakdown)` menentukan cenderung bullish/bearish/berimbang.
* **Statistik saham watchlist:** `TrendingInsightsRepository.stockStats(codes)` → `Map<String, StockStats>` (`postsToday` sejak 00.00 WIB, `bullishPct`), plus `CommunityStockStatsBuilder` yang memuat ulang tiap 5 menit. Teks `postsToday` dan `bullishShare` tersedia di lokalisasi.
* **Pratinjau komentar di kartu feed:** `Post.topComment` (komentar tingkat atas dengan suka + balasan terbanyak), `CommunityPostDetails.topComment` dan `onOpenComments`, builder `topComment`.
* **Composer:** `showCommunityComposer` dan `CommunityComposePost` menerima `initialSentiment`, `initialAction` (`CommunityComposerAction.image` / `.poll` / `.cashtag`), dan `hintText`. `CommunityComposePromptCard` kini publik, dengan tombol Bullish/Bearish/Gambar/Polling/Saham (`quickActions`, `onComposeWith`, parameter `showQuickActions` dan `onPosted`).
* **Gaya kolom composer:** ukuran hint 17 px yang terkunci dihapus; teks dan hint mengikuti `typography.body`. Builder baru `composeField` (`CommunityComposeFieldDetails`, dengan `buildField(textStyle:, hintStyle:, decoration:)`) untuk membungkus atau mengganti gaya kolom tanpa kehilangan saran `$KODE`/`@username`.
* Repost ditunda ke rilis berikutnya.

## 1.13.0

Server: urutan komentar "Disarankan/Terbaru" butuh migrasi `0142`. Di server lama komentar inline tetap jalan dari yang terlama dan pilihan urutan disembunyikan. Tidak ada perubahan yang wajib diikuti host; semua parameter baru opsional dan perilaku bawaan tetap sama.

* **Komentar inline di feed** seperti Facebook/Instagram/Quora: `postOpenMode: CommunityPostOpenMode.inlineComments` di `CommunityStreamFeed`, `CommunityStockFeed`, `CommunityHashtagFeed`, `CommunityUserProfile`, dan `CommunityFeedList` (bawaan `navigate`).
  * Tombol komentar membuka dan menutup komentar tepat di bawah kartu, tanpa navigasi. Status terbuka disimpan per post selama feed hidup, kolom komentar langsung fokus, dan Esc di desktop menutupnya. Mengetuk kartu tidak membuka detail; "Baca lebih lanjut" membentangkan teks di tempat.
  * Isinya kolom "Tambahkan komentar…", header "Komentar · Disarankan ▾", tiga komentar teratas dengan balasan ringkas, dan "Lihat N komentar lainnya" yang memuat halaman berikutnya di tempat. Jumlah komentar di kartu ikut bertambah/berkurang.
  * Logikanya sama dengan detail post: kirim langsung tampil, realtime, persetujuan dokumen hukum, kata terlarang, batas laju, moderasi dan banding, edit/hapus, lapor/blokir, suka, dan balasan bertingkat.
  * Deep link, notifikasi, dan `onPostTap` tetap memakai `CommunityPostDetail`.
* **`CommunityPostComments`** untuk menanam komentar sebuah post di mana saja: `postId`, `initialTopLevel`, `sort`, `showComposer`, `autofocusComposer`, `inline`, `commentCount`, `onOpenThread`, `onCommentCountChanged`, `builders`.
* **Urutan komentar** `CommunityCommentSort` (`top` = suka + balasan terbanyak, `latest`, `oldest`). `CommentRepositoryImpl` kini juga mengimplementasikan `SortedCommentRepository`; repository komentar buatan host tidak perlu diubah (tanpa itu komentar tampil dari yang terlama).
* Builder baru di `CommunityFeedBuilders`: `inlineComments` (`CommunityInlineCommentsDetails`) dan `commentSort` (`CommunityCommentSortDetails`). `CommunityPostDetails` mendapat `commentsExpanded` dan `onToggleComments`; `CommunityCommentDetails` mendapat `replyCount`, `hasVisibleReplies`, dan `isLastSibling`; `ThreadLinesPainter` diekspor. Kolom komentar inline memakai builder `replyComposer` yang sama.

## 1.12.1

Tidak ada perubahan yang wajib diikuti host; field baru bersifat opsional.

* **Composer pengaduan tamu memakai gaya dan builder `chat.composer` yang sama dengan chat CS.** Kolom ketik pil tanpa garis tepi, tombol kirim bulat yang berwarna aksen saat ada teks, Enter mengirim di desktop dan Shift+Enter membuat baris baru. Tamu tetap hanya bisa mengirim teks (1–2.000 karakter) tanpa saran `$saham`/`@user`, dan key `guest-composer`/`guest-send` tetap ada.
* `CommunityComposerDetails` mendapat `enabled`, `enableAutocomplete`, `fieldKey`, dan `sendKey`. Composer bawaan menyembunyikan tombol lampiran bila `onPickImage` null. Di chat CS `onPickImage` kini tetap terisi selama unggah berlangsung; builder host sebaiknya menonaktifkan tombol lampiran saat `uploading`.
* `CommunityComposerField` mendapat `fieldKey` untuk `TextField` di dalamnya.

## 1.12.0


Server: butuh migrasi `0140` (pengaduan tamu). Di server lama halaman pengaduan tamu menampilkan "Pengaduan tanpa login sedang tidak tersedia". Tidak ada perubahan antarmuka yang wajib diikuti host; parameter baru bersifat opsional.

* **Pengaduan tamu sebelum login.** Nasabah yang lupa password/PIN atau akunnya terkunci bisa menghubungi CS dari halaman login tanpa sesi dan tanpa OTP: `openCommunityGuestSupport(context)`, `CommunityGuestSupport()` (tanpa `Scaffold`), dan `CommunityGuestSupportPage` (lihat [doc/integration.md](doc/integration.md#pengaduan-tamu-dari-halaman-login)).
  * Form nama, Login ID opsional (huruf besar), chip jenis masalah dari `cs_api.guest_config`, dan cerita masalah, dengan validasi yang sama dengan `cs_api.guest_start` dan pesan galat yang jelas (`guest_disabled`, `rate_limited`, `guest_login_limit`, `invalid_*`).
  * Catatan keamanan di form dan di awal percakapan: "CS tidak pernah meminta password, PIN, atau OTP. Reset password/PIN hanya dikirim ke email yang terdaftar di akun Anda."
  * Chat dengan posisi antrean dan perkiraan waktu tunggu seperti chat CS, pesan CS bertanda resmi, pesan sistem, kolom ketik teks (1–2.000 karakter, kirim ulang bila gagal), dan tombol **Akhiri** (`cs_api.guest_end`). `cs_api.guest_poll` setiap 4 detik selama halaman terlihat, dengan jeda bertahap sampai 60 detik saat gagal.
  * Tiket selesai/ditutup, sesi kedaluwarsa, atau diakhiri nasabah menampilkan panel akhir dengan tombol **Buat pengaduan baru**.
  * Semua RPC tamu memakai anon key (skema `cs_api`) lewat jalur anonim yang sama dengan konfigurasi klien; `tokenProvider` dan penukaran token OLT tidak pernah dipanggil. Tanpa `RendezvousCommunity.initialize`, pasang `CommunityGuestSupportScope(dependencies: CommunityGuestSupportClient.anonymous(supabaseUrl: ..., anonKey: ...))`.
  * Token sesi disimpan di memori (`MemoryGuestSessionStore`) karena cache lokal paket terikat ke akun yang login. Host bisa memasang `CommunityGuestSessionStore` sendiri (misalnya penyimpanan aman) lewat `CommunityGuestSupportClient(sessions:)` atau `RendezvousCommunity.initialize(guestSessionStore:)` agar nasabah bisa kembali sampai sesi berakhir (bawaan 24 jam).
  * Builder baru di `CommunitySupportBuilders`: `guestForm` (`CommunityGuestFormDetails`), `guestSecurityNote` (`CommunityGuestSecurityNoteDetails`), `guestHeader` (`CommunityGuestHeaderDetails`); panel akhir memakai `closedBar`.
  * API: `GuestSupportRepository`, `GuestSupportConfig`, `GuestLoginProblem`, `GuestSupportToken`, `GuestSupportSession`, `GuestSupportSnapshot`, `CommunityGuestSupportDependencies`, `CommunityGuestSupportScope`, `CommunityGuestSupportClient`, `CommunityGuestSessionStore`, `MemoryGuestSessionStore`, validasi `validateGuestSupportForm`, `normalizeGuestLoginId`, `isGuestLoginId`, `isGuestMessageValid`, `guestSupportErrorOf` (`GuestSupportError`, `GuestSupportField`, `GuestSupportFieldIssue`), dan `RendezvousCommunity.guestSupport`/`guestSessions`.
* Aplikasi contoh: tombol **Tidak bisa masuk? Hubungi CS** di halaman login.

## 1.11.0

Tidak ada perubahan antarmuka repository; cukup naikkan versi.

* **Unduh video di chat CS.** Gelembung video punya tombol **Unduh video** di pojok kanan atas, terpisah dari tombol putar: di Windows, macOS, dan Linux muncul dialog simpan, di Android dan iOS lembar bagikan/simpan, dan di web file diunduh dengan nama aslinya. `CommunityVideoDetails` mendapat `downloadLabel`, `downloading`, dan `onDownload` untuk builder `chat.video`.
* Gambar chat CS kini mengikuti batas server sampai 10 MB (server migrasi `0138`); chat global tetap 5 MB.

## 1.10.0

Server: lampiran dokumen/video butuh migrasi `0131`–`0132` (layanan media 0.3.0 + ClamAV); fitur bantuan lanjutan butuh `0133`–`0136`. Di server lama fitur baru tidak tampil dan perilaku tetap seperti 1.9.0. **Perubahan antarmuka:** host yang mengimplementasikan sendiri `SupportRepository` atau `MediaRepository` perlu menambah metode baru (`attachmentPolicy`, `uploadSupportFile`, `serviceStatus`, `transcript`); `Fake`/`Mock` bawaan sudah diperbarui.

Server: fitur bantuan lanjutan butuh migrasi `0134`–`0136`. Di server lama semuanya mundur ke perilaku 1.9.0 (tanpa form, banner, survei, saran balasan, dan perkiraan waktu tunggu); transkrip butuh `0136`.

* **Bantuan lanjutan di chat CS** (diatur dari Hub, lihat [doc/features.md](doc/features.md#bantuan-lanjutan-di-chat-cs-server-migrasi-01340136)).
  * **Pertanyaan awal per topik**: setelah memilih topik (dan setelah saran artikel), topik yang punya isian
    menampilkan form singkat (teks, angka, tanggal lewat pemilih tanggal, pilihan; wajib/opsional) dengan validasi
    sama seperti server. Jawaban dikirim sebagai `p_intake` ke `cs_api.open_ticket`; galat `intake_required` dan
    `invalid_intake_answers` tampil dengan pesan yang jelas. Topik tanpa isian tetap langsung membuat tiket.
  * **Banner gangguan layanan** di chat CS, halaman pilih topik, dan Pusat Bantuan: warna per tingkat (`info`,
    `warning`, `critical`), tombol **Selengkapnya** ke artikel FAQ terkait, bisa ditutup per sesi, dan hilang saat
    server tidak lagi mengirimnya.
  * **Di luar jam layanan**: setelah memilih topik tampil jam buka berikutnya, saran artikel FAQ topik itu, dan tombol
    **Tinggalkan pesan** yang tetap membuat tiket.
  * **Survei kepuasan dari server**: pertanyaan, skala 3 (tiga wajah = 1, 3, 5) atau 5 (bintang), dan chip alasan
    untuk nilai rendah yang dikirim sebagai `p_reasons` ke `cs_api.rate_ticket`. Tanpa survei, dialog lama.
  * **Saran balasan nasabah**: chip di atas kolom ketik selama tiket aktif; diketuk = dikirim lewat composer biasa.
  * **Perkiraan waktu tunggu**: "Perkiraan menunggu ± N menit" di samping posisi antrean.
  * **Unduh transkrip** (TXT) untuk tiket selesai/ditutup dari **Tiket saya** (`cs_api.ticket_transcript`): nomor
    tiket, topik, waktu lokal, label pengirim, dan nama lampiran. Dialog simpan di desktop, lembar bagikan di
    Android/iOS, unduhan di web. **Tiket saya** tetap ada di menu ••• chat CS, juga sebelum ada tiket.
  * Builder baru di `CommunitySupportBuilders`: `incidentBanner` (`CommunitySupportIncidentDetails`), `intakeForm`
    (`CommunitySupportIntakeDetails`), `intakeField` (`CommunitySupportIntakeFieldDetails`), `surveyReasons`
    (`CommunitySupportSurveyReasonsDetails`), `replySuggestions` (`CommunitySupportReplySuggestionsDetails`).
    `CommunitySupportRatingDetails` mendapat `survey`, `values`, `faces`, `ratingLabels`, `asksReasons`,
    `selectedReasons`, `onToggleReason`, `reasons`; `CommunitySupportPageHeaderDetails` mendapat `downloadLabel`,
    `onDownload`, `downloading`, `canDownload`; `CommunityHelpSuggestionsDetails` mendapat `notice` dan `outOfHours`.
  * API: `SupportIntakeField`, `SupportIntakeOption`, `SupportIntakeType`, `SupportTopic.intake`/`hasIntake`,
    `SupportIncident`, `SupportIncidentLevel`, `SupportSurvey`, `SupportSurveyReason`, `SupportHome.incidents`,
    `SupportHome.surveys` + `survey(bahasa)`, `SupportTicket.etaMinutes` dan `quickReplies`, `SupportTranscript`,
    `SupportTranscriptMessage`, `SupportTranscriptSender`, validasi `validateSupportIntake`,
    `checkSupportIntakeAnswer`, `supportIntakePayload`, `SupportIntakeProblem`, format `formatSupportTranscript`,
    `SupportTranscriptLabels`, `SupportTranscriptFile`, `CommunityTranscriptSaver`, `saveSupportTranscript`,
    `supportTranscriptFile`, `CommunitySupportTickets(transcriptSaver:)`, `CommunityHelpCenter(support:)`.
  * Antarmuka yang berubah (implementasi host perlu ikut menyesuaikan, `Fake`/`Mock` tidak terpengaruh):
    `SupportRepository.openTicket(..., intake)`, `rateTicket(..., reasons)`, metode baru `serviceStatus()` dan
    `transcript()`.

Server: daftar format lampiran butuh migrasi `0131` dan layanan `media` yang sudah memeriksa dokumen Office dan video. Di server lama (tanpa `cs_api.attachment_policy`) chat CS tetap menerima gambar dan PDF seperti 1.9.0.

* **Lampiran dokumen lain dan video di chat CS** (format dan batas diatur Super Admin dari Hub, dibaca dari server).
  * Pemilih file chat CS menampilkan grup **Foto**, **Video**, dan **Dokumen** hanya untuk jenis yang aktif. Bawaan
    server: PDF, Word `.docx`, Excel `.xlsx`, PowerPoint `.pptx`, `.txt`, `.csv` (10 MB); MP4, MOV, WebM (25 MB,
    2 menit). Format dan ukuran dicek sebelum unggah dengan pesan yang jelas, misalnya "makro.docm tidak bisa dikirim.
    Format yang diterima: …". Grup pemilih kini selalu membawa UTI, sehingga pemilih file iOS tidak lagi gagal.
  * Selama layanan `media` memindai antivirus dan memproses video, composer menampilkan **"Memeriksa file…"**.
  * Kartu dokumen per jenis (ikon dan label PDF, Word, Excel, PowerPoint, CSV, Teks) dengan nama asli dan ukuran.
    Diketuk: di Windows, macOS, dan Linux file diunduh ke folder sementara lalu dibuka aplikasi bawaan (juga untuk
    PDF); di Android, iOS, dan web signed URL dibuka seperti sebelumnya.
  * Gelembung video dengan thumbnail dari server, durasi, dan ukuran. Android, iOS, macOS, dan web memutar di aplikasi
    (`CommunityVideoPlayerPage`, layar penuh, jeda dan geser); Windows dan Linux mengunduh video lalu membukanya di
    pemutar bawaan sistem. Tidak memakai `media_kit`.
  * Foto **HEIC/HEIF** diubah ke JPEG di perangkat sebelum dikirim (juga di chat biasa): didekode dekoder platform,
    diperkecil ke 3072 px, di-encode JPEG 85 di isolate. Di perangkat yang tidak bisa mendekode HEIC (Windows, Linux,
    Android < 9, sebagian browser) muncul pesan agar foto disimpan sebagai JPEG dulu.
  * Pesan galat baru (ID/EN) untuk `kind_disabled`, `policy_unavailable`, `office_macro`, `office_unsafe`,
    `archive_bomb`, `invalid_text`, `invalid_video`, `video_too_long`, `malware_detected`, `scanner_unavailable`,
    `attachment_too_large`, `attachment_too_long`; teks `unsupported_type`, `file_too_large`, dan
    `attachment_not_allowed` diperbarui.
  * Builder: slot baru `CommunityChatBuilders.video` (`CommunityVideoDetails`). `CommunityDocumentDetails` (slot
    `feed.document`) mendapat `type` (`CommunityDocumentType`) dan `typeLabel`. `CommunityComposerDetails` mendapat
    `attachmentPolicy`, `attachLabel`, dan `uploadingLabel`.
  * API: `CommunityAttachmentPolicy` (`legacy`, `imagesOnly`, `fromJson`, `match`), `CommunityAttachmentRule`,
    `CommunityAttachmentFormat`, `CommunityAttachmentKind`, `CommunityDocumentType` + `documentTypeOf`,
    `CommunityFileOpener`, `communityVideoPlaysInApp`, `communityOpensDownloadedFiles`, `CommunityVideoPlayerPage` +
    `showCommunityVideoPlayer`. `Attachment` punya `duration`, `thumbnail`, `isVideo`, dan `isImage`; `isDocument`
    kini `false` untuk video. `ChatOutgoingFile` punya `kind`, `format`, dan `video`.
  * Antarmuka yang bertambah metode (implementasi host perlu ikut menambah, `Fake`/`Mock` tidak terpengaruh):
    `SupportRepository.attachmentPolicy()` dan `MediaRepository.uploadSupportFile(...)`. `SupportState` punya
    `attachmentPolicy`; `MessageComposer` punya `attachmentPolicy` dan `openFilesPicker`.
  * Dependensi baru: `video_player` (BSD-3) dan `image` (MIT, Dart murni; membawa `archive` MIT). Android tidak butuh
    izin storage; catatan platform ada di [doc/integration.md](doc/integration.md#2-konfigurasi-platform).

## 1.9.0

Server: semua fitur baru butuh migrasi sampai `0130`. Library ini tetap jalan di server lama: topik memakai pemetaan bawaan dan saran FAQ di halaman pilih topik dilewati bila RPC belum ada.

* **Pusat Bantuan / FAQ** (server migrasi `0129`, gambar jawaban `0130`): `CommunityHelpCenter` dan
  `openCommunityHelpCenter(context)` menampilkan kategori, pencarian, dan artikel bantuan dua bahasa yang diatur dari
  Hub (**Konten Layanan → Pusat Bantuan**). Jawaban memakai Markdown terbatas (tebal, miring, daftar, judul, tautan hanya `https`, gambar
  hanya dari bucket `faq-images`) lewat `CommunityHelpMarkdown`, tanpa paket tambahan dan tanpa HTML.
  * "Apakah ini membantu?" **Ya**/**Tidak** dengan komentar opsional (maks. 500 huruf); pilihan sebelumnya tampil
    lagi saat artikel dibuka.
  * Tombol "Masih butuh bantuan? **Chat CS**" membuka chat CS dengan topik artikel (`openCommunitySupport(topic: ...,
    screen: 'help_center')`), atau `onContactSupport` milik host. `openCommunityHelpArticle(context, article)` membuka
    satu artikel langsung.
  * Di halaman pilih topik chat CS, setelah topik dipilih, maks. 3 artikel teratas topik itu tampil di bawah
    **"Mungkin ini membantu"** dengan pilihan **Lanjut chat dengan CS** atau **Pilih topik lain**. Bila tidak ada
    artikel, permintaan gagal, atau lebih dari 4 detik, tiket langsung dibuat seperti sebelumnya.
  * Offline: respons FAQ terakhir disimpan per bahasa di cache lokal user, jadi Pusat Bantuan tetap terbuka (dengan
    pemberitahuan kecil dan tombol **Coba lagi**); pencarian memakai isi tersimpan.
  * Builder baru `CommunityBuilders.help` (`CommunityHelpBuilders`: `searchField`, `categoryTile`, `articleTile`,
    `articleDetail`, `feedback`, `contact`, `offlineNotice`, `topicSuggestions`, `loading`, `empty`, `error`).
  * API: `HelpRepository` (`RendezvousCommunity.instance.help`), entitas `HelpCenterContent`, `HelpCategory`,
    `HelpArticle`, `HelpFeedback`, serta `CommunityHelpScope`/`CommunityHelpDependencies` untuk host dan tes.
    `CommunitySupportScope.maybeOf` ditambahkan.

* **Pengaturan geser untuk membalas oleh host:** `CommunitySwipeToReplyScope` dengan `CommunitySwipeToReplySettings`
  (`enabled`, `threshold` dalam px, arah `mine`/`others` berupa `CommunitySwipeDirection.right`/`left`, `haptic`).
  Bawaan tetap: aktif, 56 px, kanan untuk semua pesan, dengan getar. Contoh gaya WhatsApp iOS:
  `CommunitySwipeToReplySettings(mine: CommunitySwipeDirection.left)`. Pasang sekali, misalnya di `MaterialApp.builder`.

* **Tanggal mengambang saat menggulir chat** ala WhatsApp: saat daftar pesan digulir ke pesan lama, label hari pesan
  teratas yang terlihat ("Hari ini", "Kemarin", nama hari, atau tanggal) menempel di tengah atas daftar, lalu memudar
  sendiri 1,5 detik setelah guliran berhenti (muncul 150 ms, hilang 300 ms). Tidak muncul di posisi pesan terbaru dan
  disembunyikan saat pemisah tanggal asli sedang tepat di atas. Slot builder `CommunityChatBuilders.floatingDate`
  (`CommunityDayDetails`, sama dengan `dayDivider`).

* **Topik chat CS sepenuhnya dari server** (server migrasi `0127`): deskripsi, ikon, dan gaya setiap topik, serta judul
  dan petunjuk halaman pilih topik, diatur dari Hub (Konten Layanan → Topik chat CS). Tampilan bawaan menampilkan
  deskripsi di bawah nama, ikon dari server, dan nama merah untuk gaya `danger`. Host tidak perlu lagi menulis
  deskripsi atau ikon sendiri di builder `topicTile`.
  * `SupportTopic`: `description`, `icon` (kunci, misalnya `account`, `wallet`, `shield`), `style` (`normal`/`danger`),
    getter `danger`. `CommunitySupportTopicDetails.danger`. `supportTopicIconFor(topic)` memetakan kunci ke `IconData`;
    tanpa kunci (server lama) tetap memakai pemetaan per kode.
  * `SupportHome.topicPicker` (`SupportTopicPickerTexts` dengan `title`/`hint` per bahasa), `topicTitle(bahasa)`,
    `topicHint(bahasa)`. Kosong = teks bawaan library.

* **Email, nomor telepon, dan alamat `www.` di teks bisa diketuk** (postingan, komentar, chat, dan chat CS).
  * Email menjadi `mailto:`, nomor telepon Indonesia (`08…`, `+62…`, `021-…`, minimal 10 digit, boleh dipisah
    spasi atau `-`) menjadi `tel:`. Saat diketuk muncul pilihan **Kirim email**/**Telepon** atau **Salin**
    (`showCommunityContactActions`, slot `CommunitySharedBuilders.contactActions` dengan
    `CommunityContactActionsDetails`). Tanggal, nomor tiket, dan nomor rekening yang tidak diawali `0` tidak ikut.
  * `www.contoh.co.id` tanpa `https://` dibuka sebagai `https://`, tetap lewat dialog konfirmasi tautan.
  * Chat CS kini memakai `SocialText` (tanpa mention, cashtag, dan hashtag), sehingga tautan, email, dan telepon di
    pesan CS ikut bisa diketuk. Salin teks tetap lewat menu pesan.
  * `parseSocialText` punya parameter opsional `contacts` (bawaan `false`; email/telepon muncul sebagai
    `LinkSegment` dengan skema `mailto:`/`tel:`), `cashtags`, dan `mentions` (bawaan `true`). `SocialText` punya
    `contacts`, `cashtags`, dan `mentions` (bawaan `true`). Tidak ada jenis segmen baru, jadi `switch` lama tetap jalan.

* **Geser untuk membalas ala WhatsApp.** Di layar sentuh, gelembung pesan (milik sendiri maupun orang lain) bisa
  digeser ke kanan: ikon balas muncul perlahan, getar halus saat melewati ambang 56 px, dan saat dilepas pesan itu
  dibalas lalu kolom input langsung fokus. Geser pendek, geser ke kiri, atau drag mouse tidak memicu balasan, jadi
  memilih teks dengan mouse di desktop tetap bisa. Berlaku juga untuk gelembung dari builder `chat.message`.

## 1.8.0

* **Header halaman turunan chat CS bisa diganti.** Slot builder baru `CommunitySupportBuilders.pageHeader`
  (`CommunitySupportPageHeaderDetails`: `title`, `subtitle`, `ticket`, `onBack`, `onClose`) dipakai halaman
  **Tiket saya** dan transkrip tiket, sehingga host yang menampilkan `CommunitySupportChat` di panel samping bisa
  menyamakan gaya header dan menambah tombol tutup panel. Tanpa builder, header tetap `AppBar` bawaan, kini dengan
  tombol tutup bila `CommunitySupportChat.onClose` diisi.
  * `onClose` milik `CommunitySupportChat` diteruskan ke kedua halaman itu (`CommunitySupportPageHeaderDetails.onClose`).
  * Transkrip memisahkan judul dan nomor tiket: judul = nama topik, `subtitle` = `#nomor` (sebelumnya digabung
    `nomor · topik` di judul), dan `ticket` berisi tiket yang dibuka.
  * Halaman tetap dibuka di navigator terdekat (`Navigator.of(context)`), jadi navigasi tetap di dalam panel host.
  * Halaman **Tiket saya** kini ikut membawa `CommunitySupportScope` dari chat CS yang membukanya.

## 1.7.0

* **Tombol ke pesan terbaru** ala WhatsApp: lingkaran ⌄ di kanan bawah daftar pesan muncul saat posisi menjauh
  dari pesan terbaru, dengan badge jumlah pesan masuk selama itu (`99+`); sekali tekan langsung ke bawah. Slot builder
  `CommunityChatBuilders.jumpToLatest` (`CommunityJumpToLatestDetails`).

* **Info pesan ala WhatsApp.** Desktop/tablet (≥ 600 px): panel kecil di samping gelembung (bukan dialog), bagian
  **DIBACA**/**TERKIRIM** (grup: **DIBACA OLEH**/**TERKIRIM KE**) dalam kotak membulat, `•••` selama memuat atau bila
  belum ada, tutup dengan klik di luar atau Esc. Ponsel: halaman **Info pesan** penuh (tombol kembali) dengan gelembung
  pesan di atas dan kartu Dibaca/Terkirim beserta waktu, atau daftar pembaca grup dengan avatar.
  `CommunityMessageInfoDetails.anchored`, `showCommunityMessageInfo(context, message, anchor:)`.

* **Kolom input tetap rapi di desktop:** `CommunityComposerField` memakai kepadatan visual standar, sehingga kolom
  input chat/postingan/komentar tetap setinggi 48 px dengan teks di tengah walau aplikasi memakai `VisualDensity.compact`
  (bawaan Flutter di Windows, macOS, dan Linux). Sebelumnya teks turun sekitar 5 px.

* **Pesan sistem chat CS mengikuti bahasa aplikasi** (server migrasi `0123`): server menyimpan teks setiap pesan
  sistem tiket dalam Bahasa Indonesia dan Inggris (`payload.texts`, templat dari Pengaturan → Pesan otomatis, tanggal
  diformat per bahasa); `SupportSystemNotice` memilih sesuai `Localizations.localeOf(context)` dan ikut berganti saat
  bahasa diganti. Pesan lama tanpa terjemahan tetap memakai `body`. `supportNoticeText(message, languageCode)`.

* **Chat: balas pesan dan tempel gambar ala WhatsApp** (tanpa naik versi; API lama tidak berubah, semua tambahan
  opsional).
  * Composer: kolom input dan tombol kirim sama tinggi (48 px) dan sejajar; kartu "sedang membalas" di dalam kolom input
    dengan garis warna pengirim, nama tampilan, cuplikan (ikon untuk foto/dokumen), dan tombol tutup.
  * Kutipan di gelembung menampilkan nama tampilan pengirim (bukan `@username`, termasuk nama CS) dan "Anda" untuk pesan
    sendiri. Mengetuk kutipan menggulir ke pesan asli lalu menyorotnya sebentar; halaman lama dimuat bila perlu.
  * Hover tidak lagi melebarkan atau menyempitkan gelembung: ruang aksi selalu tetap.
  * Tempel gambar dengan Ctrl+V/⌘V (paket `pasteboard`, Apache-2.0) atau dari keyboard Android; BMP dari clipboard
    Windows diubah ke PNG dan diperkecil bila > 5 MB. Tanpa gambar di clipboard, teks ditempel seperti biasa.
  * Lampiran tidak langsung terkirim, seperti di web Hub: gambar/PDF dari pemilih file (bisa beberapa sekaligus),
    tempel, atau keyboard masuk antrean di atas kolom input (thumbnail 56 px atau kartu PDF dengan nama dan ukuran,
    masing-masing bisa dihapus), maksimal 4 per pesan, lalu dikirim bersama teks dalam satu pesan saat Enter/tombol
    kirim. Antrean tetap ada bila unggahan gagal. `ChatRoomCubit.sendWithFiles`, `ChatOutgoingFile`,
    `CommunityComposerDetails.files`/`onRemoveFile`.
  * Ikon tombol lampiran: klip kertas bila PDF diizinkan (chat CS), ikon gambar bila hanya gambar.
  * Setelah mengirim pesan, daftar chat menggulir sekali ke pesan terbaru (juga saat sedang membaca pesan lama).
  * Penampil gambar bergaya Google Chat: bar atas berisi avatar, nama pengirim, dan waktu kirim; tombol Perkecil,
    Perbesar, Balas, Beri reaksi, Salin gambar (ke clipboard), Unduh, menu ⋮ (Putar, Ukuran pas layar), dan Tutup
    dengan ikon outline yang seragam; panah bulat di tepi layar; toast "Gambar disimpan/disalin" di dalam penampil;
    pintasan ←/→, +/−, 0, Esc. Penampil gambar layar penuh: ketuk foto di gelembung chat atau di Info pesan untuk membuka; zoom (cubit/scroll),
    geser atau ←/→ antar foto, Esc/✕ menutup, tombol **Unduh** (desktop: dialog Simpan sebagai; ponsel: lembar
    berbagi untuk menyimpan; web: unduhan browser) memakai cache gambar yang sama. Info pesan kini menampilkan foto
    dan PDF pesan. `showCommunityImageViewer`, slot `CommunitySharedBuilders.imageViewer`
    (`CommunityImageViewerDetails`), `AttachmentGrid(onOpen:)`.
  * Teks chat bisa diseleksi dengan mouse dan disalin di desktop dan web (`SelectionArea` meliputi header room,
    pesan, kutipan, pesan sistem, header chat CS, dan Info pesan; kolom input tidak). Di ponsel tekan lama tetap
    membuka menu aksi berisi Salin.
  * Detail builder baru: `CommunityMessageDetails.replyToName`/`onReplyTap`, `CommunityComposerDetails.replyToName`/
    `onPaste`/`onContentInserted`. Aplikasi host perlu build ulang penuh (plugin native baru), bukan hot reload.
  * **Info pesan** ala WhatsApp (server migrasi `0122`, RPC `get_message_info`): waktu terkirim dan dibaca per penerima
    untuk pesan sendiri di DM, grup, dan chat CS; dialog di desktop, bottom sheet di ponsel, ikut diperbarui saat tanda
    terima berubah. Slot builder `CommunityChatBuilders.messageInfo` (`CommunityMessageInfoDetails`), entitas
    `MessageInfo`/`MessageRecipientInfo`, dan antarmuka `MessageInfoRepository` (terpisah dari `ChatRepository`, jadi
    implementasi host tidak rusak).
  * Menu ⋮ saat hover (Balas, Salin, Info pesan, Laporkan, Hapus) dan entri Salin/Info pesan di menu tekan lama.
    `CommunityMessageDetails.onCopy`/`onInfo`.

* **Tampilan bawaan baru: editorial + pola feed/chat umum.** Hanya tampilan; fungsi, perilaku, navigasi, dan API lama
  tidak berubah (semua tambahan opsional). Warna aksen tetap dari `ColorScheme.primary` aplikasi host. Rincian:
  [doc/design.md](doc/design.md).
  * **Token desain** `CommunityStyle` (`ThemeExtension`, diturunkan dari `ThemeData` host bila tidak dipasang):
    latar, permukaan, border, divider, teks primer/sekunder/tersier, pil, chip, skeleton, `sectionGap` — semuanya
    mengikuti tema host (`scaffoldBackgroundColor`, `ColorScheme`), tanpa warna yang dipatok, plus
    `CommunitySpacing`, `CommunityRadii`, `CommunityTypography`, `CommunityAvatarSizes` (tambahan `post`, `comment`,
    `reply`, `profile`). Mode terang dan gelap, kontras teks AA diuji. `CommunityTheme.of` kini di-cache per tema.
  * **Komponen dasar** (diekspor, masing-masing punya slot builder): `CommunityCard`, `CommunityAuthorRow`,
    `CommunityActionPill`/`CommunityActionButton`/`CommunityActionBar`, `CommunitySectionHeader`, `CommunityDivider`,
    `CommunityTag`, `CommunityLoadingView`, `CommunitySkeletonBox`, `CommunityBump`, `EditorialSection`.
  * **Feed & post**: post selebar layar (tanpa margin/border/radius) dipisah jalur `sectionGap`; baris pertama pendek
    tampil sebagai judul; isi dipotong 4 baris dengan "Baca lebih lanjut"; gambar full-bleed dengan rasio terjaga dan
    grid 2×2 "+N" (`AttachmentGrid(edgeToEdge: true)`); pil "Suka · N" dengan animasi sekali jalan dan haptic; detail
    dengan chip topik di atas judul dan bar aksi menempel; chip `$KODE`/`#hashtag` tidak lagi dobel di feed.
  * **Komentar** bergelembung dengan baris "waktu · Suka · Balas", indentasi balasan dengan garis tipis
    (`CommunityTheme.threadIndent` bawaan 16 → 40).
  * **Profil**: avatar besar, statistik ringkas (post, pengikut, mengikuti), bio, tombol Ikuti dan Kirim pesan sama
    lebar. **Pencarian**: chip filter, hasil berikon. **Compose**: header penulis, field lega, alat berlabel.
  * **Chat**: gelembung sendiri terisi aksen (gelap: `primaryContainer`), pengelompokan pesan berurutan, avatar dan nama
    pengirim per grup, waktu + centang di dalam gelembung, reaksi menumpang di sudut gelembung, pemisah tanggal berupa
    pil, indikator mengetik tiga titik (berhenti sendiri, mati bila animasi dinonaktifkan), composer berbentuk pil dengan
    tombol kirim bulat. Daftar room: avatar 52, belum dibaca ditebalkan, badge aksen.
  * **Chat CS**: pesan sistem sebagai kartu kecil, quick reply berupa pil, kartu rating baru.
  * **Notifikasi**: avatar dengan ikon jenis di pojok, nama pelaku tebal, bagian "Baru"/"Sebelumnya" berdasarkan status
    baca, latar lembut untuk yang belum dibaca.
  * **State kosong/error/loading**: ikon besar berlatar aksen lembut, judul opsional (`CommunityEmptyView(title:)`),
    skeleton statis berbentuk post/komentar (tanpa animasi berulang).
  * Halaman pengaturan, akun, banding, legal, dan banner sistem/persetujuan/offline mengikuti gaya yang sama;
    `CommunityConsentBanner` bawaan kini selebar penuh (`margin: EdgeInsets.zero`).
* **Builder untuk semua bagian visual.** Pola tetap `CommunityPartBuilder<T>` = `(context, details, fallback)`.
  * Set baru: `CommunitySharedBuilders` (komponen dan widget bersama), `CommunityDiscoveryBuilders` (pencarian, hashtag,
    trending), `CommunitySupportBuilders` (chat CS dan tiket), `CommunitySettingsBuilders` (akun, privasi DM, banding,
    legal), `CommunitySystemBuilders` (banner, kill switch, offline, persetujuan); semuanya lewat
    `CommunityBuilders(shared:, discovery:, support:, settings:, system:)`.
  * Slot baru di set lama: `CommunityFeedBuilders` (+18, mis. `postMenu`, `feedTabs`, `composeToolbar`,
    `attachmentImage`, `replyComposer`, `composeAuthor`), `CommunityChatBuilders` (+18, mis. `messageActions`,
    `reactions`, `receipt`, `roomNotice`, `shareTarget`, `requestTile`), `CommunityProfileBuilders` (`menu`,
    `messageButton`), `CommunityNotificationBuilders` (`icon`, `section`).
  * Inventaris lengkap per widget: [doc/builders.md](doc/builders.md); contoh: [doc/customization.md](doc/customization.md).
* **Perlu diperhatikan host:** warna gelembung dan badge belum dibaca bawaan berubah (pasang `CommunityTheme` sendiri
  untuk mempertahankan warna lama); ikon suka kini hati (`favorite_border`/`favorite`) dengan warna aktif baru
  `CommunityTheme.like` (bawaan `#E0245E`, gelap `#FF5C8A`) dan `CommunityActionPill(activeColor:)`; `CommunityTheme.threadIndent` bawaan 40; teks
  "sedang mengetik…" di dalam room kini hanya label pembaca layar (header tetap menampilkannya). String baru:
  `readMore`, `notifGroupNew`, `notifGroupEarlier`, `profileStatPosts`, `profileStatFollowers`.
* **Popup promo di tengah layar (backend: field banner `display`, `image_url`, `cta_label`, `frequency` + RPC
  `record_banner_event`).** Banner `display: "popup"` tidak lagi tampil sebagai strip; pasang
  `CommunityPromoPopupHost(child:, enabled:, onBannerLink:)` sekali di halaman utama host. Maksimal satu popup per sesi
  aplikasi (per user), prioritas tertinggi yang lolos frekuensi `once`/`daily`/`every_open` (catatan per user + banner di
  penyimpanan lokal paket), ditunda selama ada route/dialog lain di atas halaman host, tidak tampil saat
  `update_required` atau sebelum login. Tampilan bawaan: overlay 60%, kartu ≤ 360 radius 16, gambar 4:5–16:9, tombol
  utama aksen, "Nanti", ✕ bila `dismissible`, animasi fade + scale 200 ms. Event `impression`/`click`/`dismiss` dikirim
  tanpa menunggu dan gagal diam-diam. Rincian dan tabel perilaku: [doc/features.md](doc/features.md#popup-promo-170).
  * Baru: `CommunityPromoPopupHost`, `CommunityPromoPopupCard`, `showCommunityPromoPopup`, slot
    `CommunitySystemBuilders.popup` (`CommunityPromoPopupDetails`), `CommunityPromoPopups`,
    `CommunityPromoPopupDependencies` (interface opsional; `RendezvousCommunity` mengimplementasikannya, dependensi
    fitur buatan host tanpa interface ini tidak menampilkan popup), `BannerEventRepository`,
    `PromoPopupHistoryRepository`, field `CommunityBanner.display`/`imageUrl`/`ctaLabel`/`frequency` + `isPopup`/`link`,
    enum `CommunityBannerDisplay`, `CommunityBannerFrequency`, `CommunityBannerEvent`, `CommunityScope.maybeOf`, string
    `promoPopupCta`, `promoPopupLater`, `promoPopupClose`, `promoPopupLabel`.
  * **Tautan banner ke host:** `onBannerLink(context, uri, banner)` (`FutureOr<bool>`, `true` = sudah ditangani) di
    `initialize`/`create`, `CommunityCallbacks`, `CommunityBannerHost`, dan `CommunityPromoPopupHost` (per widget
    didahulukan). Tidak ditangani: `https`/`http` lewat dialog konfirmasi seperti sebelumnya, skema lain (mis.
    `olt://…`) diabaikan. Tanpa callback perilaku banner strip tidak berubah.
  * App contoh memasang popup host (matikan: `--dart-define=OLT_PROMO_POPUP=false`); `example/integration_test/*`
    memakai `ExampleApp(promoPopups: false)`. Scene screenshot baru `system_promo_popup`, `system_promo_popup_text`.
* **Alat pengembang:** harness screenshot `flutter test tool/screenshots/screenshots_test.dart` (font Roboto dari SDK,
  output `build/screenshots/`, tidak ikut CI).
* **Kill switch `social_disabled` kini `403` (backend `0109`, T24).** Backend tidak lagi menjawab `503` (`PT503`) untuk
  penolakan kill switch karena PostgREST menganggap setiap `503` sebagai database putus. Klien 1.3.0 ke atas mengenali
  `social_disabled` dari kodenya; bedanya hanya `CommunityException.kind`: `forbidden` (sebelumnya `unavailable`),
  sehingga pesan chat yang ditolak langsung gagal alih-alih dicoba ulang otomatis oleh outbox.
* Tes integrasi membaca anon key cadangan dari `../chat_service_supabase/docker/secrets/anon_key` (repo backend di folder
  sebelah); `OLT_SOCIAL_ANON_KEY` tetap diutamakan. E2E: `support_test` mencakup tiket aktif yang dilanjutkan;
  `app_test` menggulir ke komentar di detail post.

## 1.6.0

* **Typing di room besar (backend `0106`).** Room saham dan grup dengan anggota ≥ `rooms.typing_aggregate_members`
  (bawaan 50) tidak lagi menyiarkan typing per orang. Server mengirim event `typing_summary` (`count`, `ttl_ms`, tanpa
  identitas) paling sering sekali per `rooms.typing_summary_seconds` (3 dtk) per room. Mulai
  `rooms.typing_off_members` (2.000) typing mati. Room tampil "Seseorang sedang mengetik…" atau
  "Beberapa orang sedang mengetik…" dan hilang sendiri setelah `ttl_ms`. DM, grup kecil, dan chat CS tidak berubah.
  * Baru: `RoomTypingSummary` (subtipe `RoomSignal`), `TypingSummaryChanged` (subtipe `ChatRoomEvent`),
    `ChatRoomState.typingOthers`/`anyoneTyping`, `CommunityTypingDetails.count`, string `typingSomeone`.
    `switch` exhaustif milik host atas `RoomSignal`/`ChatRoomEvent` perlu cabang baru.
* **Presence hanya di DM.** Channel `room:<id>` room saham dan grup bergabung tanpa presence (tidak `track`, tidak
  `onPresenceSync`). Presence memang hanya dipakai untuk titik online DM. Server menolak `track` di room saham dan room
  non-CS dengan anggota ≥ `rooms.presence_max_members` (50; room saham: `rooms.presence_stock_members`, bawaan selalu); channel tetap tersambung. Chat CS tetap memakai presence.
* **Daftar chat: room saham ikut terbarui (backend `0107`).** Selama `CommunityChatList` terlihat (`TickerMode` aktif,
  aplikasi di depan, online), pratinjau, waktu, dan jumlah belum dibaca room saham diambil lewat RPC ringan
  `get_room_previews` (≤ 50 room per panggilan, tanpa hitungan anggota) tiap `rooms.preview_poll_seconds`
  (bawaan 15 dtk, dijepit 5 dtk–5 mnt) × 0,75–1,25 acak, dan langsung saat aplikasi kembali ke depan bila poll terakhir
  > 5 dtk. Room yang lebih baru naik ke atas; pratinjau tidak pernah mundur. Tanpa room saham di daftar tidak ada poll.
  * Baru: `RoomPreviewRepository` (opsional, seperti `MessageIndexRepository`), `RoomPreview`, `RoomPreviewPage`.
    Repository buatan host tanpa interface ini tidak memoll.
  * Backend tanpa `0107` (`PGRST202`): polling berhenti untuk sesi itu, perilaku sama dengan 1.5.0.
* Klien 1.5.0 pada backend `0106`/`0107`: indikator typing tidak muncul di room besar, `track` presence di room saham
  ditolak tanpa error yang terlihat (channel dan pesan tetap jalan), daftar room saham tetap terbarui saat dimuat ulang.

## 1.5.0

* **Realtime pesan lewat Broadcast dari server (backend `0098`).** Pesan baru, diubah, dihapus, dan disembunyikan
  (room saham, DM, grup, dan chat CS) datang sebagai event `message`/`message_hidden` di topik privat `room:<id>`,
  bukan lagi `postgres_changes` tabel `messages`. Daftar chat dan `DeliveryTracker` mendengarkan `room_activity`
  di topik privat `user:<id>` milik sendiri. Tidak ada perubahan API publik; host tidak perlu mengubah kode.
* **Keamanan:** klien tidak lagi mengirim broadcast. Typing dikirim lewat RPC `send_typing` (identitas dari JWT).
  Server menolak broadcast klien ke topik room, dan event dengan `room_id` room lain diabaikan.
* **Mengisi celah berbasis horizon (backend `0103`, temuan T18/T19):** `ChatRoomCubit` menambal pesan yang
  dibuang Realtime saat channel room tersambung, berkala selama room terbuka, dan saat aplikasi kembali ke depan.
  * Titik awal adalah **horizon** per room: `(created_at, id)` terbaru yang sudah dikonfirmasi server (halaman
    pertama, muat ulang, atau gap-fill sebelumnya), dikurangi `gapOverlap`. Pesan yang hanya datang lewat
    Realtime tidak memajukan horizon, sehingga lubang di tengah aliran (event dibuang batas tenant, atau pesan
    yang commit saat Realtime membuat ulang slot replikasi) ikut tertambal, bukan hanya ekornya.
  * Room saham, DM, dan grup memakai `get_message_ids` (hanya id) lalu `get_messages_by_ids` untuk pesan yang
    belum ada. Chat CS memakai `get_messages(p_after)`. Maksimal 5 halaman; lebih dari itu room dimuat ulang
    dari pesan terbaru. Duplikat digabung lewat `id`/`client_id`.
  * Setelah sambung ulang, gap-fill menunggu jeda acak 0–5 dtk (ratusan klien yang sambung ulang serentak tidak
    lagi memanggil RPC bersamaan), lalu berjalan sekali lagi 5–10 dtk kemudian. Gap-fill berkala diacak
    45 dtk ± 25% per putaran. Join pertama dan resume tetap langsung.
  * Parameter opsional `ChatRoomCubit(gapFillInterval: 45 dtk, gapOverlap: 10 dtk, reconnectJitter: 5 dtk,
    gapRecheckDelay: 5 dtk, random:)`; `Duration.zero` mematikan masing-masing.
  * Baru: `MessageIndexRepository` + `MessageIdPage` (diekspor). Repository chat buatan host yang
    mengimplementasikannya ikut memakai jalur id; yang tidak tetap memakai `getMessagesAfter`.
  * Pesan dari pengirim yang terlibat blokir datang sebagai referensi dan diambil lewat `get_messages` (RLS tetap
    menyaring). Cache offline tidak berubah.
  * Baru: `CommunityConnectivity.resumes` dan `notifyResumed()`; `RendezvousCommunity` memanggilnya saat
    `onResume`.
* Butuh backend dengan migrasi `0098` dan `0103`. Klien 1.4.x tetap tersambung, tetapi tidak menerima pesan baru secara
  realtime (hanya saat memuat ulang) dan typing-nya tidak sampai.

## 1.4.0

* **Perbaikan:** `CommunityChatBuilders.merge()` kini menyertakan `stockCard`, sehingga scope bersarang
  (`CommunityChatRoom(builders: ...)`, `withChatBuilders`, scope di halaman yang dibuka package) tidak lagi
  membuang builder kartu saham milik host. Tes regresi + tes analyzer
  (`test/tool/merge_completeness_test.dart`) yang memastikan setiap `merge`/`copyWith`/`lerp` di package
  meneruskan semua field.
* **Perbaikan:** di desktop/web, scroll cepat saat kursor berada di atas tombol bertooltip tidak lagi membekukan
  input mouse. Semua list lazy package memakai `addAutomaticKeepAlives: false`, sehingga baris yang sedang di-hover
  tidak ditahan di luar layar (bug Flutter flutter/flutter#193566). Dijaga oleh `test/tool/list_keep_alive_test.dart`.
* Baru: builder UI untuk feed, notifikasi, profil, dan badge dengan pola yang sama seperti chat
  (`CommunityPartBuilder<T>(context, details, fallback)` + scope + `merge`):
  * `CommunityFeedBuilders`: `postCard`, `postAvatar`, `postHeader`, `postBody`, `attachments`, `linkPreview`,
    `stockTags`, `actionBar`, `poll`, `pinnedMarker`, `loading`, `empty`, `error`, `comment`
    (`CommunityPostDetails`, `CommunityLinkPreviewDetails`, `CommunityPollDetails`,
    `CommunityPinnedMarkerDetails`, `CommunityCommentDetails`) dengan handler like/komentar/bagikan/bookmark/
    edit/hapus/laporkan/blokir/banding/buka profil/buka saham/buka hashtag/vote.
  * `CommunityNotificationBuilders`: `item`, `header`, `loading`, `empty`, `error`.
  * `CommunityProfileBuilders`: `header`, `stats`, `followButton`.
  * `CommunityBadgeBuilders`: `label` (semua badge label sekaligus), `official`, `supportOfficial`, `bot`,
    `roomModerator`, `sentiment`, `verified`, `count`, `countOverlay`; dipakai di badge akun resmi, CS resmi,
    bot, moderator room, sentimen, centang terverifikasi, jumlah belum dibaca room/permintaan pesan, dan badge
    chat/CS/notifikasi. Widget baru `CommunityCountOverlay`.
  * `CommunityBuilders` + `CommunityBuildersScope` memasang kelima set sekaligus (bersarang = digabung), dan
    ikut terbawa ke halaman yang dibuka package. Parameter `builders:` baru di `CommunityFeedList`,
    `CommunityStreamFeed`, `CommunityNotificationList`, `CommunityUserProfile`.
  * Detail status daftar bersama: `CommunityListLoadingDetails`, `CommunityListEmptyDetails`,
    `CommunityListErrorDetails`. `CommunityPartBuilder` kini diekspor dari `shared`.
  * Tanpa builder, tampilan bawaan tidak berubah.
* Baru: gambar didekode seukuran tampilan (layout × `devicePixelRatio`, kelipatan 64 px, cover, maks 2048 px)
  untuk avatar, lampiran (post, chat, post yang dibagikan, permintaan pesan), dan link preview, dengan kunci
  cache stabil (`storage:<bucket>/<path>`, parameter tanda tangan URL dibuang) lewat `CommunityImageProvider`,
  `CommunityNetworkImage`, `CommunityImageLoader`, `CommunityImageScope`.
* Baru: cache gambar di disk per user (`<application support>/rendezvous_community/images/<user id>/`), LRU
  berdasarkan byte dan kedaluwarsa: `RendezvousCommunity.initialize(imageCache: CommunityImageCacheConfig(
  maxBytes: 200 MB, maxAge: 30 hari))`, `CommunityImageCacheConfig.disabled()`. Hanya aktif bila
  `offlineCache: true`. Dihapus bersama cache offline saat `signOut()`, `deleteMyAccount()`,
  `clearLocalCache()`, dan ganti user. Lampiran chat CS (`cs-documents`, `CommunitySupportChat`, riwayat tiket)
  tidak pernah disimpan ke disk; host bisa menandai layar lain dengan `CommunityImagePersistence`. Web tanpa
  cache disk. Tanpa dependensi baru (memakai `http`, `path_provider`, `crypto` yang sudah ada).
* Baru: tes performa scroll (`example/integration_test/perf_scroll_test.dart` +
  `example/test_driver/perf_driver.dart`, target `make perf-flutter`) dengan 200 post dan 500 pesan palsu,
  budget p90 build < 8 ms, p90 raster < 16 ms, tidak ada frame > 32 ms kecuali frame pertama; penjaga murah
  di `flutter test` untuk daftar lazy dan ukuran dekode gambar.
* Daftar feed memberi `ValueKey` per post, daftar notifikasi per item.
* Contoh app: tombol untuk kartu post kustom dan bentuk badge kustom (`example/lib/custom_feed_style.dart`).

## 1.3.0

* **Butuh backend dengan migrasi `0068`–`0086`** (keamanan konten, permintaan DM, banding,
  integritas pasar, pencarian, trending, edit/bookmark/reaksi/bagikan, preferensi notifikasi,
  konfigurasi klien, analitik, link preview, `moderation_status`) serta layanan `link-preview`
  dan `classifier`. Fitur baru dibaca lewat `get_client_config`; backend lama tanpa RPC ini
  membuat fitur baru tetap tampil tetapi gagal dengan pesan umum.
* Baru: konfigurasi klien & kill switch. `RendezvousCommunity.initialize(appVersion: ...,
  platform: CommunityPlatform..., onUpdateRequired: ...)` (`android`, `ios`, `web`, `windows`,
  `macos`, `linux`; default dari platform yang berjalan) memanggil `get_client_config` saat start, saat login,
  saat aplikasi kembali ke foreground, dan tiap 5 menit (sebelum login lewat anon key).
  `clientConfig`, `clientConfigChanges`, `refreshClientConfig()`. Saat `social_enabled = false`
  feed, composer, detail post, pencarian, trending, bookmark, room non-CS, dan daftar chat (kecuali
  room CS) menampilkan `CommunityUnavailableView`; host bisa menggantinya lewat
  `CommunityAvailabilityScope(builder: ...)` atau `CommunitySocialGate(unavailableBuilder: ...)`.
  Error `social_disabled` dari server langsung mematikan UI sosial. `CommunityUpdateListener`
  dan `onUpdateRequired` dipanggil sekali saat `update_required` menjadi `true`. Flag yang dibaca:
  `search`, `trending`, `bookmarks`, `post_edit`, `message_reactions`, `share_post_to_chat`,
  `notification_prefs`, `analytics` (`CommunityFlags`).
* Baru: pesan error terlokalisasi untuk `new_account_restricted` (gambar/tautan),
  `link_blocked`, `contact_blocked`, `content_blocked`, `slow_mode` (dengan hitung mundur dari
  `details`/`Retry-After`, `CommunityException.retryAfter`), `dm_not_allowed`,
  `dm_request_limit`, `social_disabled`, `edit_window_expired`, `poll_not_editable`,
  `image_blocked`, `classifier_unavailable`, `moderation_unavailable`, `appeal_exists`,
  `appeal_window_closed`, `appeal_not_allowed`, `query_too_short`/`query_too_long`,
  `share_not_allowed`. Pesan tidak menyebut kategori atau kata yang cocok.
  `appeal_reviewer_conflict` (khusus staf) tidak diberi pesan khusus.
* Baru: label "Menunggu tinjauan" untuk post, komentar, dan pesan milik sendiri yang
  `moderation_status = held`, label "Disembunyikan moderator" + "Ajukan banding" untuk yang
  `hidden`, serta label pada gambar yang diunggah dengan respons `"held": true`
  (`Attachment.held`, `UploadedObject.held`).
* Baru: permintaan pesan DM. Entri "Permintaan pesan" dengan jumlah di atas `CommunityChatList`
  (`MessageRequestsEntry`), `CommunityMessageRequests` / `openCommunityMessageRequests`,
  room permintaan dengan gambar diburamkan sampai diterima, aksi Terima / Tolak /
  Blokir & laporkan. Saat DM dibuka, `get_dm_request_state` menentukan status: pengirim melihat
  "Pesan Anda masih berupa permintaan (n/3)" lalu pemberitahuan batas, penerima bisa langsung
  "Terima" dari room (`DmRequestState`, `MessageRequestRepository.requestState`).
  Pengaturan "Siapa yang bisa mengirim pesan langsung" (`CommunityDmPolicySettings`) di
  Privasi & akun.
* Baru: banding. `showCommunityAppealDialog`, `CommunityAppeals` / `openCommunityAppeals`
  ("Banding saya": sanksi aktif, "Konten yang dimoderasi" dari `get_my_moderated_content`
  (post/komentar/pesan yang disembunyikan atau dihapus moderator 90 hari terakhir, dengan banding
  terakhirnya), dan status banding), notifikasi dan push tipe `appeal`
  (`NotificationType.appeal`).
* Baru: room saham menampilkan slow mode, hitung mundur di composer, dan pesan yang disematkan
  (`get_stock_room_state` + event realtime `room_state`).
* Baru: preferensi notifikasi per jenis (di aplikasi / push), jam tenang WIB
  (`CommunityNotificationSettings`, bagian "Notifikasi" di Privasi & akun), dan teks notifikasi
  gabungan ("Budi dan 4 lainnya menyukai konten Anda") dari `actor_count`/`actors`.
* Baru (`0086`): lima jenis notifikasi OLT di pengaturan notifikasi, dalam bagian "Notifikasi OLT"
  dengan keterangan singkat: `olt.trade` (Transaksi), `olt.funds` (Dana), `olt.market` (Pasar),
  `olt.info` (Info), `olt.promo` (Promo; push default mati). Semua jenis OLT kini punya sakelar
  di aplikasi dan push; sakelar di aplikasi hanya disembunyikan bila server mengirim
  `in_app: null`. Jenis yang belum dikenal ditampilkan dengan namanya. Konstanta baru
  `notificationFundsType`, `notificationMarketType`, `notificationOltInfoType`,
  `notificationPromoType`, `isOltNotificationType()`, dan `NotificationTypePreference.isOlt`.
* Baru: pesan OLT di kotak notifikasi (`type = announcement`, `payload.source = "olt"`) tampil
  dengan judul/isi sesuai bahasa aplikasi (`id`/`en`, cadangan `id` lalu `en`, atau teks biasa)
  dan ikon netral per jenis (ikon khusus untuk kategori `important` dan `promo`), tanpa avatar.
  `AppNotification.isOlt`, `oltKind`, `oltCategory`, `localizedTitle()`, `localizedBody()`.
  `AppNotification.title`/`body` kini `null` (bukan error) bila nilainya bukan teks.
* Baru: callback `onOltNotificationTap` di `RendezvousCommunity.initialize`/`create` dan
  `CommunityCallbacks` (`CommunityOltNotificationTapCallback`). Mengetuk pesan OLT di kotak
  notifikasi menandainya terbaca lalu memanggil callback dengan seluruh payload (`kind`,
  `category`, `message_id`, `cust_id`, `title`, `body`, `data`) plus `notification_id`.
  `openCommunityPush` meneruskan push OLT (`source: "olt"`) ke callback yang sama, menandai
  `notification_id` terbaca, dan mengembalikan `true`; tanpa callback tetap `false`.
* Baru: pencarian (`CommunitySearch` / `openCommunitySearch`: tab Semua/Post/Pengguna/Saham/
  Hashtag, debounce 300 ms, paginasi), feed hashtag (`CommunityHashtagFeed`), hashtag trending.
  `SocialText` kini membuat `#hashtag` dan tautan `http(s)` bisa diketuk; tautan dibuka setelah
  dialog konfirmasi yang menampilkan domain asli (`openCommunityLink`). Skema lain tidak bisa
  diketuk. Callback baru `onHashtagTap`.
* Baru: link preview (`LinkPreviewCard`, `LinkPreviewLoader`) untuk URL pertama di post,
  komentar, dan pesan: judul, deskripsi, situs, gambar dari bucket `link-previews`, domain akhir.
  `get_link_previews` dipanggil sekali per batch layar; status `pending` diulang paling banyak
  dua kali (3 dan 10 detik).
* Baru: `CommunityTrending` (saham, naik daun, populer, hashtag; jendela 24 jam/7 hari) dan
  `CommunityStockSentiment(stockCode:)` untuk halaman saham host.
* Baru: edit post dan komentar dalam jendela edit (menu "Edit" hanya 15 menit pertama, bukan post
  polling), label "(diedit)".
* Baru: bookmark (menu dan tombol di kartu post) dan `CommunityBookmarks`.
* Baru: reaksi pesan chat (tekan lama atau tombol hover → 6 emoji, chip jumlah, realtime
  `reaction`), tidak tersedia di chat CS.
* Baru: "Kirim ke chat" di menu post (`showSharePostToChat`) dan kartu post di pesan
  (`SharedPostCard`, termasuk "Post tidak tersedia").
* Baru: `showCommunityComposer(context, initialStock:, initialImage: CommunityComposerImage(...))`
  untuk membagikan chart dari OLT; gambar diunggah lewat media gateway.
* Baru: label Bot (`Post.isBot`) dan Resmi (`Post.authorIsOfficial`).
* Baru: analitik ringan (`CommunityAnalytics`): `feed_open`, `post_create`, `comment_create`,
  `message_send`, `stock_tap`, `search`, `share_chart`, dan `trackOrderTap()` untuk host.
  Batch maks 50, dikirim tiap 60 detik, saat 20 event terkumpul, atau saat aplikasi ke latar
  belakang; batch gagal dibuang; berhenti bila server menjawab `disabled`. Hanya properti
  whitelist yang dikirim, tidak pernah teks konten atau kata kunci.
* Baru: `isCommunityPush(data)` dan `isOltPush(data)`. Tanpa `onOltNotificationTap`,
  `openCommunityPush` mengembalikan `false` untuk push `olt.*` (`source: "olt"`, `cust_id`,
  `message_id`, plus `data` dari OLT seperti `screen`) supaya host yang menanganinya.
* **Butuh migrasi `0087`–`0090`** untuk fitur berikut (backend lama: banner kosong, laporan
  notifikasi/draf/kartu saham gagal tanpa mengganggu UI lain).
* Baru (`0089`): banner aplikasi dari `get_client_config` (`ClientConfig.banners`, `CommunityBanner`,
  level `info`/`warning`/`critical`). `CommunityBannerHost(maxVisible: 3, builder:)` untuk dipasang
  host; tampil otomatis di atas feed Terbaru/Mengikuti. Urut `priority` lalu `starts_at`, banner yang
  sudah berakhir disembunyikan, tautan dibuka lewat dialog konfirmasi `openCommunityLink`. Banner
  `dismissible` yang ditutup disimpan lokal per user (`BannerDismissals`, maks 100 id); yang tidak
  bisa ditutup selalu tampil.
* Baru (`0088`): laporan dibuka/diketuk notifikasi (`report_notification_event`). Membuka item kotak
  notifikasi atau push melapor `opened`; mengikuti tujuannya melapor `tapped` (`notification_id`
  lebih dulu, lalu `campaign_id`/`broadcast_id` dari data push). Kirim lalu lupakan, tiap event
  sekali per sumber, diantrekan di memori saat offline dan dikirim ulang saat koneksi kembali
  (`NotificationReporter`, `RendezvousCommunity.reportNotificationOpened/Tapped(data)` untuk host).
* Baru (`0087`): jenis notifikasi `followed_post` (buka postingan), `watchlist_digest` (buka feed saham
  teratas lewat `onStockTap`), `moderation` (buka "Banding saya", menampilkan bisa/tidaknya banding),
  dan `mention` dari room saham (buka room). Nilai enum baru `NotificationType.followedPost`,
  `watchlistDigest`, `moderation`, `notificationTypeFromKey()`, `openCommunityNotification()`.
  Pengaturan notifikasi menampilkan jenis baru; sakelar in-app nonaktif bila `in_app_locked`
  (`NotificationTypePreference.inAppLocked`).
* Baru (`0090`): draf postingan. Composer menyimpan otomatis (jeda 1,5 detik) ke perangkat lalu
  `save_post_draft` dengan `p_base_updated_at`; `draft_conflict` → versi yang lebih baru dipakai dan
  pengguna diberi tahu; `draft_limit` / offline → draf tetap di perangkat. Terbit memakai
  `client_draft_id` sebagai `client_id` sehingga server menghapus drafnya. `CommunityPostDrafts` /
  `openCommunityPostDrafts` untuk melanjutkan atau menghapus draf, `showCommunityComposer(draft:)`,
  `CommunityDrafts`, `PostDraft`.
* Baru (`0090`): kartu saham di chat. Tombol "Kirim kartu saham" di composer (bukan chat CS), maksimal
  3 kode; lampiran `{"type": "stock", "code"}` tampil sebagai kartu (`ChatMessage.stockCodes`,
  `StockCards`, builder `CommunityChatBuilders.stockCard`). Nama/harga dari host lewat callback baru
  `stockInfo` (`CommunityStockInfo`); ketuk → `onStockTap`. `ChatExtrasRepository.sendStockCards`,
  `ChatRoomCubit.sendStockCards`.
* `CommunityFeatureDependencies` bertambah `notificationReporter`, `bannerDismissals`, `drafts`.
* Baru: cache offline (bawaan aktif, `initialize(offlineCache: false)` untuk mematikan). Database
  lokal per user komunitas (drift + SQLite di Android/iOS/Windows/macOS/Linux, memori di web)
  menyimpan halaman pertama daftar room (tanpa room CS), pesan terakhir per room (bawaan 200,
  `initialize(offlineMessageLimit:)`, dipangkas otomatis), dan halaman pertama feed
  Terbaru/Mengikuti/saham (20 saham terakhir). Saat dibuka, data tersimpan langsung tampil lalu
  diganti data server di latar belakang; server tetap sumber kebenaran (edit, hapus, reaksi, dan
  `moderation_status` di baris ikut tersimpan, pesan yang tidak lagi dikembalikan server dalam
  rentang halaman yang sama dihapus dari cache). Saat koneksi kembali, layar yang masih
  menampilkan data tersimpan memuat ulang sendiri. Skema bernomor versi (`CommunityDatabase.version`).
* Baru: outbox pesan teks. Pesan yang dikirim saat offline atau gagal karena jaringan disimpan
  bersama `client_id`, tampil "Menunggu dikirim" (`MessageStatus.pending`), lalu dikirim ulang
  dengan backoff (2 detik, maks 1 menit) dan segera saat koneksi kembali, aplikasi kembali ke
  foreground, atau realtime tersambung lagi. Urutan per room dijaga; server menolak duplikat lewat
  `client_id`. Error permanen (`content_blocked`, `dm_request_limit`, `consent_required`,
  `slow_mode` setelah 3 percobaan di latar belakang, dll.) menandai pesan gagal beserta alasannya
  (`ChatMessage.sendError`) dengan tombol "Coba lagi" dan "Hapus" (`CommunityMessageDetails.onDiscard`,
  `ChatRoomCubit.discard`, `MessageDeliveryNotice`). Lampiran gambar/PDF tidak masuk antrean:
  saat offline ditolak dengan pesan jelas (kode `attachment_offline`).
* Baru: indikator offline. `CommunityConnectivity` menilai koneksi dari hasil request ke server dan
  status realtime (tanpa plugin konektivitas); saat offline memeriksa ulang lewat
  `get_client_config` (5 detik, naik sampai 1 menit). `CommunityOfflineBanner` tampil di atas
  daftar chat dan feed; room chat memakai builder `connectionBanner` dengan
  `CommunityConnectionDetails.offline`.
* Privasi: database lokal dihapus saat `signOut()`, `deleteMyAccount()`, `clearLocalCache()`, saat
  sesi komunitas berganti user, dan saat aplikasi dibuka offline oleh user OLT lain. Token tidak
  pernah disimpan; pemilik database dicocokkan lewat hash SHA-256 dari `iss`+`sub` token OLT.
  Chat CS tidak di-cache.
* API baru: `RendezvousCommunity.instance.clearLocalCache()`, `connectivity`, `offlineCacheEnabled`,
  `chatCache`, `feedCache`, `outbox`, `CommunityOfflineScope` + `CommunityOfflineDependencies`,
  `ChatCacheRepository`, `FeedCacheRepository`, `MessageOutbox`, `OutboxMessage`. Parameter cubit
  baru (opsional): `ChatRoomCubit(cache:, outbox:, connectivity:)`, `ChatListCubit(cache:,
  connectivity:)`, `FeedCubit(cache:, connectivity:)`; state baru `stale`.
* Dependensi baru: `drift` (MIT), `sqlite3` (MIT; SQLite dibundel lewat build hooks, tanpa
  `sqlite3_flutter_libs`), `path_provider` (BSD), `path` (BSD), `crypto` (BSD); dev: `drift_dev` (MIT).
* Logger baru `RendezvousCommunity.Config`, `RendezvousCommunity.Analytics`, dan
  `RendezvousCommunity.Offline`.
* Kompatibilitas: `CommunityDependencies` tidak berubah; fitur baru lewat antarmuka baru
  `CommunityFeatureDependencies` dan `CommunityFeatureScope` (bawaannya
  `RendezvousCommunity.instance`; tanpa keduanya fitur baru tersembunyi). Parameter baru semua
  opsional. **Perlu perhatian:** subclass baru pada sealed class `RoomSignal` (`RoomReaction`,
  `RoomStateSignal`), `ChatRoomEvent` (`ReactionChanged`, `StockRoomStateChanged`), dan
  `SocialTextSegment` (`HashtagSegment`, `LinkSegment`), serta nilai enum
  `NotificationType.appeal`, `followedPost`, `watchlistDigest`, `moderation`, dan `MessageStatus.pending`:
  `switch` lengkap di kode host perlu
  cabang baru.
  `parseSocialText` hanya menghasilkan segmen baru bila `hashtags: true` / `links: true`.
* Perbaikan: lampiran `{"type": "post"}` dari pesan bagikan post tidak lagi membuat
  `get_messages` gagal di-parse (versi ≤ 1.2.0 gagal membaca room yang berisi post yang dibagikan).

## 1.2.0

* **Wajib backend baru: unggahan lewat media gateway.** Gambar post, gambar chat,
  PDF chat CS, dan foto profil kini dikirim ke
  `POST {supabaseUrl}/media/v1/object/{bucket}/{path}` (header `apikey`,
  `Authorization: Bearer <JWT sosial>`, `Content-Type`), bukan langsung ke Storage.
  Backend harus menjalankan layanan `media` (route Kong `/media/v1`, migrasi
  `0063_media_uploads`). Backend lama tanpa `/media/v1` membuat unggahan gagal
  dengan pesan "Unggahan file sedang tidak tersedia" (kode `media_unavailable`).
  Paket memakai `path` dan `mime` dari respons, karena server bisa mengganti
  ekstensi sesuai isi file; `width`/`height` ikut tersimpan di lampiran gambar.
  Hanya foto profil yang mengirim `x-upsert: true`. GIF tetap boleh untuk gambar
  post dan chat; foto profil GIF ditolak sebelum diunggah. Sesi kedaluwarsa (401)
  diperbarui sekali lalu unggahan diulang.
* Baru: pesan error terlokalisasi (id/en) untuk kode media gateway:
  `unsupported_type`, `file_too_large`, `empty_file`, `invalid_image`,
  `image_too_large`, `invalid_pdf`, `pdf_encrypted`, `pdf_active_content`,
  `upload_forbidden`, `too_many_uploads`, `busy`, `storage_unavailable`,
  `storage_error`. Kode lokal composer untuk gambar di atas 5 MB berganti dari
  `image_too_large` menjadi `file_too_large` (sama dengan server); `image_too_large`
  kini berarti resolusi gambar terlalu besar.
* Baru: Syarat & Ketentuan, Pedoman Komunitas, dan Kebijakan Privasi.
  `RendezvousCommunity.instance.legalDocuments()`, `pendingLegalDocuments()`, dan
  `acceptLegalDocuments(ids)` (RPC `get_legal_documents`, `accept_legal_document`).
  Daftar dokumen dicache per sesi di `CommunityConsent`: dimuat sekali saat login,
  dimuat ulang setelah setuju, tidak dipanggil ulang tiap rebuild.
* Baru: `showCommunityConsent(context)` membuka alur persetujuan (dialog di layar
  lebar, layar penuh di ponsel) berisi dokumen wajib yang belum disetujui, pembaca
  teks lengkap (judul, versi, tanggal berlaku, "Yang berubah"), satu kotak centang
  "Saya telah membaca dan menyetujui …", dan tombol "Setuju" untuk semuanya.
  Hasilnya `true` bila semua disetujui. Komponen lepas: `CommunityConsentView`,
  `CommunityLegalDocumentReader`, `showCommunityLegalDocument`.
* Baru: gerbang persetujuan otomatis. Bila membuat post, komentar, atau mengirim
  pesan chat ditolak server dengan `consent_required`, alur persetujuan terbuka;
  setelah setuju, aksi yang sama diulang satu kali (draf dan `client_id` sama).
  Bila ditunda, draf tetap ada (teks composer tidak dihapus, pesan chat menjadi
  "Gagal terkirim" dan bisa dikirim ulang) dan muncul pesan singkat. Chat CS tidak
  pernah memicu alur ini. Kirim ulang otomatis setelah koneksi pulih tidak membuka
  dialog. Gerbang yang sama bisa dipakai host lewat `communityConsentGate(context)`.
* Baru: `CommunityConsentBanner` tampil di atas feed (stream, saham, profil) bila
  ada dokumen wajib yang belum disetujui, misalnya "Pedoman Komunitas diperbarui —
  tinjau dan setujui." Bisa ditutup untuk sesi ini; muncul lagi bila ada dokumen
  wajib baru.
* Baru: privasi & akun (UU PDP). `exportMyData()` mengembalikan
  `CommunityDataExport` (JSON UTF-8 rapi + nama file
  `data-komunitas-<username>-<yyyyMMdd>.json`); dibatasi server 3 kali sehari.
  `deleteMyAccount()` menghapus akun komunitas lalu membersihkan sesi komunitas di
  perangkat tanpa login ulang otomatis; login berikutnya membuat profil komunitas
  baru yang kosong. Akun trading tidak tersentuh.
* Baru: `CommunityAccountSettings` / `openCommunityAccountSettings(context,
  onAccountDeleted: ...)` ("Privasi & akun"): tautan dokumen hukum, "Unduh data saya"
  (desktop: dialog simpan `file_selector`; Android/iOS/web: bagikan file, web
  mengunduh bila Web Share API tidak tersedia), dan "Hapus akun komunitas" dengan
  penjelasan dampak, konfirmasi mengetik `HAPUS` (`DELETE` di bahasa Inggris), dan
  indikator proses. Cara menyimpan file bisa diganti lewat `exportSaver`.
* Dependensi baru: `share_plus` (BSD-3-Clause). Dibutuhkan karena `file_selector`
  tidak punya dialog simpan di Android, iOS, dan web. Dependensi transitif barunya
  (`share_plus_platform_interface`, `path_provider*`, `jni_flutter`, `objective_c`,
  `hooks`, `code_assets`, `record_use`, `pub_semver`, `yaml`) berlisensi BSD/MIT;
  `tool/license_audit.dart` lulus.
* Logger baru `RendezvousCommunity.Account`. Isi ekspor dan token tidak pernah
  masuk log.
* Tidak ada perubahan yang memecah API Dart: `CommunityDependencies` tidak berubah.
  Fitur dokumen hukum dan akun lewat antarmuka baru `CommunityAccountDependencies`
  dan `CommunityAccountScope` (bawaannya `RendezvousCommunity.instance`).
  `ChatRoomCubit` menerima parameter opsional `consent`.
* Membutuhkan migrasi `0062_legal_documents` dan `0063_media_uploads` serta
  layanan `media`.

## 1.1.0

* Baru: push notification. `RendezvousCommunity.instance.registerPushToken(token,
  platform: CommunityPushPlatform.android, locale: ..., appVersion: ...)` mendaftarkan
  token FCM milik app ke akun yang sedang login; token otomatis pindah ke akun baru
  bila akun berganti, dan dilepas saat `signOut()`. `unregisterPushToken()` mematikan
  push untuk perangkat ini. `openCommunityPush(context, message.data)` membuka
  postingan, chat, chat CS, profil, atau tautan pengumuman dari push yang diketuk dan
  menandai notifikasinya terbaca; nilainya `false` untuk push yang bukan milik paket.
  Paket tidak bergantung pada Firebase (panduan: `docs/push/README.md`).
* Baru: postingan tersemat dan pengumuman resmi tampil di atas stream umum dan stream
  saham (`FeedRepository.getPinned`, `PinnedPost`), tanpa diulang di daftar biasa.
* Baru: badge **Resmi** untuk akun resmi perusahaan sekuritas di semua nama pengguna
  (`OfficialAccounts`, `CommunityOfficialScope`).
* Baru: notifikasi jenis `announcement` (judul dan isi dari kampanye; diketuk membuka
  postingan atau tautan `https`).
* Logger baru `RendezvousCommunity.Push`.
* Tidak ada perubahan yang memecah API: `CommunityDependencies` tidak berubah.

## 1.0.0

* Breaking: package `olt_social` berganti nama menjadi `rendezvous_community`.
  Import `package:olt_social/olt_social.dart` menjadi
  `package:rendezvous_community/rendezvous_community.dart`.
* Breaking: prefix `Olt` dihapus dari API publik. `OltSocial` menjadi
  `RendezvousCommunity`, `OltSocialException`/`OltSocialErrorKind` menjadi
  `CommunityException`/`CommunityErrorKind`, `OltSocialLocalizations` menjadi
  `CommunityLocalizations`, `context.oltL10n` menjadi `context.communityL10n`,
  dan widget `Olt*` menjadi `Community*`. Parameter `oltTokenProvider` menjadi
  `tokenProvider`. Tabel lengkap ada di
  `doc/migration-1.0.md`.
* Baru: logger terpusat berbasis `package:logging` (BSD-3) dengan logger per
  komponen `RendezvousCommunity.Auth/Chat/Feed/Realtime/Support`.
  Host memasang handler lewat `RendezvousCommunity.initialize(logHandler: ...,
  logLevel: ...)`. Field log terstruktur (`CommunityLogEvent`) dan data
  sensitif (token, JWT, password, OTP, isi pesan/post, nomor rekening, NIK)
  disamarkan otomatis.
* Pesan exception internal, `assert`, dan deskripsi tes kini berbahasa Inggris.
  Teks yang dilihat user tidak berubah.
* Tidak ada perubahan API backend, skema database, nama topik Realtime, atau
  data di perangkat. Library tidak menyimpan apa pun di perangkat, jadi update
  tidak membuat user logout.

## 0.3.0

* Prinsip integrasi: server hanya memvalidasi token login ke OLT. Order, daftar
  dan nama saham, harga, serta data nasabah tetap milik app OLT.
* Baru: `OltSocial.initialize(stockSearch: ...)` (`OltStockSearch`,
  `StockSuggestion`) untuk saran `$KODE` dari daftar saham milik app, dan
  `OltStockFeed(stockName: ...)` untuk nama saham di header.
* Breaking: `Stock` kini hanya `code`, `watcherCount`, dan `watching`
  (`StockType`, `name`, `sector` dihapus). `StockRepository.searchStocks` dan
  `isWatching` dihapus; `getStock` memakai RPC `get_stock`.
* Breaking: chat CS tanpa kartu order/transaksi dana. `SupportCard`,
  `SupportCardKind`, `SupportOrder`, parameter `card` di `OltSupportChat`,
  `OltSupportPage`, dan `openOltSupport`, `SupportRepository.sendCard` dan
  `recentOrders`, `OltSupportMessageActions.onOpenCard`, serta
  `MessageKind.card` dihapus. Pesan kartu lama tampil sebagai teks.
* Breaking: `OltSupportStaff` dihapus karena web CS kini hanya versi React.
* Membutuhkan migrasi `0037_client_owned_business_data`.

## 0.2.0

* Builder untuk kustomisasi UI chat: `OltChatBuilders` (pesan, composer, header
  room, mengetik, banner koneksi, pemisah hari, tile room, header daftar chat,
  loading, kosong, error) lewat `OltChatBuildersScope` atau parameter `builders`
  di `OltChatList`/`OltChatRoom`. Setiap builder menerima data siap tampil,
  handler yang sudah tersambung ke logika package, dan tampilan bawaan.
* Komponen siap pakai ikut diekspor: `OltComposerField`, `AttachmentGrid`,
  `ReceiptIcon`, `OltRoomAvatar`.
* Lazy load: pesan lama dan daftar room tetap dimuat walau halaman pertama
  belum memenuhi layar. Daftar room kini dimuat per halaman (30, cursor).
* Setelah tersambung ulang, pesan yang terlewat disusulkan per 100 sampai habis;
  bila lebih dari 500, room dimuat ulang dari pesan terbaru.
* Breaking: `ChatRepository.getRooms({cursor, limit})` mengembalikan
  `Paged<ChatRoom>`, ada `getRoom(roomId)` baru, dan `getMessagesAfter`
  mengembalikan `Paged<ChatMessage>`. Membutuhkan migrasi `0036_chat_room_paging`.

## 0.1.0

* Rilis awal: feed & feed saham, compose dengan autocomplete `$KODE`/`@user`,
  thread komentar berantai, reaksi, follow/block/watch, chat realtime
  (DM, grup, room saham) dengan typing indicator & read receipt,
  notifikasi, laporan konten, lokalisasi Indonesia & Inggris.
