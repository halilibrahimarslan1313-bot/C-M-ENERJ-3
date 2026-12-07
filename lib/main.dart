import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const CimEnerjiApp());
}

class CimEnerjiApp extends StatelessWidget {
  const CimEnerjiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CİM ENERJİ - Aslan',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF12151C),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE2B857),
          secondary: Color(0xFF2E7D5B),
          surface: Color(0xFF1A1F2B),
        ),
      ),
      home: const RobotSahaKontrolEkrani(),
    );
  }
}

class SahaTema {
  static const Color arkaPlan = Color(0xFF12151C);
  static const Color kartYuzey = Color(0xFF1A1F2B);
  static const Color butonPasif = Color(0xFF232A38);
  static const Color kenarlik = Color(0xFF2E3748);
  static const Color altinAcik = Color(0xFFF6E0A2);
  static const Color altinOrta = Color(0xFFD9A74A);
  static const Color altinKoyu = Color(0xFF9A6B21);
  static const Color aktifYesil = Color(0xFF266D50);
  static const Color aktifYesilKenar = Color(0xFF5EEAD4);
  static const Color uyariKirmizi = Color(0xFFA83232);
  static const Color yaziAna = Color(0xFFF1F5F9);
  static const Color yaziIkincil = Color(0xFF94A3B8);
}

class IhtisamliAslanPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final outerMane = Path()
      ..moveTo(w * 0.50, h * 0.04)
      ..cubicTo(w * 0.70, h * 0.04, w * 0.88, h * 0.14, w * 0.94, h * 0.32)
      ..cubicTo(w * 0.99, h * 0.48, w * 0.94, h * 0.70, w * 0.80, h * 0.84)
      ..cubicTo(w * 0.70, h * 0.94, w * 0.60, h * 0.98, w * 0.50, h * 0.98)
      ..cubicTo(w * 0.40, h * 0.98, w * 0.30, h * 0.94, w * 0.20, h * 0.84)
      ..cubicTo(w * 0.06, h * 0.70, w * 0.01, h * 0.48, w * 0.06, h * 0.32)
      ..cubicTo(w * 0.12, h * 0.14, w * 0.30, h * 0.04, w * 0.50, h * 0.04)
      ..close();

    canvas.drawPath(
      outerMane,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0.0, -0.2),
          radius: 0.85,
          colors: [Color(0xFFD97706), Color(0xFF78350F), Color(0xFF271003)],
        ).createShader(Rect.fromLTWH(0, 0, w, h)),
    );

    final innerMane = Path()
      ..moveTo(w * 0.50, h * 0.11)
      ..cubicTo(w * 0.66, h * 0.11, w * 0.80, h * 0.21, w * 0.84, h * 0.37)
      ..cubicTo(w * 0.88, h * 0.53, w * 0.81, h * 0.72, w * 0.67, h * 0.83)
      ..cubicTo(w * 0.58, h * 0.90, w * 0.42, h * 0.90, w * 0.33, h * 0.83)
      ..cubicTo(w * 0.19, h * 0.72, w * 0.12, h * 0.53, w * 0.16, h * 0.37)
      ..cubicTo(w * 0.20, h * 0.21, w * 0.34, h * 0.11, w * 0.50, h * 0.11)
      ..close();

    canvas.drawPath(
      innerMane,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFDE68A), Color(0xFFB45309), Color(0xFF451A03)],
        ).createShader(Rect.fromLTWH(w * 0.1, h * 0.1, w * 0.8, h * 0.8)),
    );

    canvas.drawCircle(Offset(w * 0.26, h * 0.23), w * 0.075, Paint()..color = const Color(0xFF271104));
    canvas.drawCircle(Offset(w * 0.74, h * 0.23), w * 0.075, Paint()..color = const Color(0xFF271104));

    final headPath = Path()
      ..moveTo(w * 0.50, h * 0.19)
      ..cubicTo(w * 0.64, h * 0.19, w * 0.73, h * 0.28, w * 0.74, h * 0.41)
      ..cubicTo(w * 0.75, h * 0.53, w * 0.70, h * 0.63, w * 0.62, h * 0.70)
      ..cubicTo(w * 0.58, h * 0.78, w * 0.42, h * 0.78, w * 0.38, h * 0.70)
      ..cubicTo(w * 0.30, h * 0.63, w * 0.25, h * 0.53, w * 0.26, h * 0.41)
      ..cubicTo(w * 0.27, h * 0.28, w * 0.36, h * 0.19, w * 0.50, h * 0.19)
      ..close();

    canvas.drawPath(
      headPath,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0.0, -0.1),
          radius: 0.75,
          colors: [Color(0xFFFCD34D), Color(0xFFD97706), Color(0xFF78350F)],
        ).createShader(Rect.fromLTWH(w * 0.24, h * 0.19, w * 0.52, h * 0.59)),
    );

    void drawEye(double cx, double cy) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cx, cy), width: w * 0.11, height: h * 0.065),
        Paint()..color = const Color(0xFF1C0A00),
      );
      canvas.drawCircle(Offset(cx, cy), w * 0.032, Paint()..color = const Color(0xFFF59E0B));
      canvas.drawCircle(Offset(cx, cy), w * 0.017, Paint()..color = Colors.black);
      canvas.drawCircle(Offset(cx - w * 0.01, cy - h * 0.008), w * 0.008, Paint()..color = Colors.white);
    }

    drawEye(w * 0.37, h * 0.42);
    drawEye(w * 0.63, h * 0.42);

    final nosePad = Path()
      ..moveTo(w * 0.43, h * 0.56)
      ..quadraticBezierTo(w * 0.50, h * 0.54, w * 0.57, h * 0.56)
      ..cubicTo(w * 0.57, h * 0.61, w * 0.52, h * 0.64, w * 0.50, h * 0.64)
      ..cubicTo(w * 0.48, h * 0.64, w * 0.43, h * 0.61, w * 0.43, h * 0.56)
      ..close();
    canvas.drawPath(nosePad, Paint()..color = const Color(0xFF2A0E05));

    final muzzlePaint = Paint()..color = const Color(0xFFFEF3C7).withOpacity(0.85);
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.44, h * 0.67), width: w * 0.13, height: h * 0.08), muzzlePaint);
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.56, h * 0.67), width: w * 0.13, height: h * 0.08), muzzlePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class RobotSahaKontrolEkrani extends StatefulWidget {
  const RobotSahaKontrolEkrani({super.key});

  @override
  State<RobotSahaKontrolEkrani> createState() => _RobotSahaKontrolEkraniState();
}

class _RobotSahaKontrolEkraniState extends State<RobotSahaKontrolEkrani> with WidgetsBindingObserver {
  WebSocketChannel? _channel;
  StreamSubscription? _wsSubscription;
  int _baglantiOturumId = 0;

  final AudioPlayer _alarmPlayer = AudioPlayer();
  late final Uint8List _tuuAlarmWavBytes;
  final TextEditingController _ipController = TextEditingController(text: "192.168.4.1:81");
  File? _ozelAslanFoto;

  bool _espBagli = false;
  bool _baglaniyor = false;
  bool _dialogAcik = false;
  String _telefonYerelIp = "Ağ taranıyor...";
  String _bagliAgDurumu = "Bağlı Değil";
  bool _kontrolSayfasi = false;

  int? _gercekPil;
  bool _espAktif = false;
  bool _btsSolAktif = false;
  bool _btsSagAktif = false;
  bool _fircaSuAktif = false;
  bool _onLazerAlarm = false;
  bool _arkaLazerAlarm = false;
  String _espSurusModu = "DUR";
  String _espHizKademesi = "";

  int _calismaSaniyesi = 0;
  DateTime? _sonVeriZamani;
  Timer? _saatVeWatchdogTimer;
  Timer? _sesDonguTimer;
  String _durumMesaji = "Sistem Hazır — ESP32 Wi-Fi bağlantısı bekleniyor";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _tuuAlarmWavBytes = _tuuTuuTuuSesOlustur();
    _yerelAgIpKontrolEt(otomatikBaglan: true);

    _saatVeWatchdogTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_espBagli) {
        if (_sonVeriZamani != null && DateTime.now().difference(_sonVeriZamani!).inSeconds > 5) {
          _tumSistemiSifirla("ESP32 veri akışı kesildi (Zaman aşımı)");
          return;
        }
        setState(() => _calismaSaniyesi++);
      }
    });
  }

  Uint8List _tuuTuuTuuSesOlustur() {
    const int sampleRate = 22050;
    final List<int> pcm = [];
    for (int b = 0; b < 3; b++) {
      for (int i = 0; i < (sampleRate * 0.20).toInt(); i++) {
        final int val = (28000 * sin(2 * pi * 780 * i / sampleRate)).toInt();
        pcm.add(val & 0xFF);
        pcm.add((val >> 8) & 0xFF);
      }
      for (int i = 0; i < (sampleRate * 0.11).toInt(); i++) {
        pcm.add(0);
        pcm.add(0);
      }
    }
    final int dataSize = pcm.length;
    final ByteData header = ByteData(44);
    header.setUint32(0, 0x52494646, Endian.big);
    header.setUint32(4, 36 + dataSize, Endian.little);
    header.setUint32(8, 0x57415645, Endian.big);
    header.setUint32(12, 0x666d7420, Endian.big);
    header.setUint32(16, 16, Endian.little);
    header.setUint16(20, 1, Endian.little);
    header.setUint16(22, 1, Endian.little);
    header.setUint32(24, sampleRate, Endian.little);
    header.setUint32(28, sampleRate * 2, Endian.little);
    header.setUint16(32, 2, Endian.little);
    header.setUint16(34, 16, Endian.little);
    header.setUint32(36, 0x64617461, Endian.big);
    header.setUint32(40, dataSize, Endian.little);

    final out = BytesBuilder();
    out.add(header.buffer.asUint8List());
    out.add(pcm);
    return out.toBytes();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      _yerelAgIpKontrolEt(otomatikBaglan: !_espBagli);
    }
  }

  Future<void> _yerelAgIpKontrolEt({bool otomatikBaglan = false}) async {
    try {
      final arayuzler = await NetworkInterface.list(type: InternetAddressType.IPv4);
      String bulunanIp = "Wi-Fi Bağlı Değil";
      bool espAltAginda = false;

      for (final ag in arayuzler) {
        for (final adres in ag.addresses) {
          if (!adres.isLoopback) {
            bulunanIp = adres.address;
            if (adres.address.startsWith("192.168.4.")) {
              espAltAginda = true;
              break;
            }
          }
        }
        if (espAltAginda) break;
      }

      if (!mounted) return;
      setState(() {
        _telefonYerelIp = bulunanIp;
      });

      if (otomatikBaglan && espAltAginda && !_espBagli && !_baglaniyor) {
        _espSoketineBaglan();
      }
    } catch (_) {
      if (mounted) {
        setState(() => _telefonYerelIp = "IP Okunamadı");
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _saatVeWatchdogTimer?.cancel();
    _sesDonguTimer?.cancel();
    _baglantiOturumId++;
    _wsSubscription?.cancel();
    try {
      _channel?.sink.close();
    } catch (_) {}
    _ipController.dispose();
    _alarmPlayer.dispose();
    super.dispose();
  }

  Future<void> _eskiSoketiKapat() async {
    _baglantiOturumId++;
    final eskiSub = _wsSubscription;
    _wsSubscription = null;
    final eskiCh = _channel;
    _channel = null;

    if (eskiSub != null) {
      try {
        await eskiSub.cancel();
      } catch (_) {}
    }
    if (eskiCh != null) {
      try {
        await eskiCh.sink.close();
      } catch (_) {}
    }
  }

  Future<void> _tuuTuuTuuCal() async {
    if (!mounted) return;
    try {
      await _alarmPlayer.stop();
      await _alarmPlayer.play(BytesSource(_tuuAlarmWavBytes, mimeType: 'audio/wav'));
      HapticFeedback.heavyImpact();
    } catch (_) {}
  }

  void _lazerDurumuGuncelle(bool onLazer, bool arkaLazer) {
    if (!mounted) return;
    final alarmVar = onLazer || arkaLazer;
    final oncekiAlarm = _onLazerAlarm || _arkaLazerAlarm;

    setState(() {
      _onLazerAlarm = onLazer;
      _arkaLazerAlarm = arkaLazer;
    });

    if (alarmVar && !oncekiAlarm) {
      _tuuTuuTuuCal();
      _sesDonguTimer?.cancel();
      _sesDonguTimer = Timer.periodic(const Duration(milliseconds: 1400), (_) {
        if (!mounted) {
          _sesDonguTimer?.cancel();
          return;
        }
        if (_onLazerAlarm || _arkaLazerAlarm) {
          _tuuTuuTuuCal();
        } else {
          _sesDonguTimer?.cancel();
        }
      });
    } else if (!alarmVar) {
      _sesDonguTimer?.cancel();
      _alarmPlayer.stop();
    }
  }

  Future<void> _aslanLogoSec() async {
    final picker = ImagePicker();
    final secilen = await picker.pickImage(source: ImageSource.gallery, maxWidth: 512);
    if (!mounted) return;
    if (secilen != null) {
      setState(() => _ozelAslanFoto = File(secilen.path));
    }
  }

  Future<void> _espSoketineBaglan() async {
    await _eskiSoketiKapat();
    if (!mounted) return;

    final int oturumId = _baglantiOturumId;
    final String hedefAdres = _ipController.text.trim().isEmpty ? "192.168.4.1:81" : _ipController.text.trim();

    setState(() {
      _baglaniyor = true;
      _durumMesaji = "ESP32 bağlantısı kuruluyor (ws://$hedefAdres)...";
    });

    try {
      final soket = WebSocketChannel.connect(Uri.parse('ws://$hedefAdres'));
      await soket.ready.timeout(const Duration(seconds: 4));

      if (!mounted || oturumId != _baglantiOturumId) {
        try {
          await soket.sink.close();
        } catch (_) {}
        return;
      }

      _channel = soket;
      setState(() {
        _espBagli = true;
        _baglaniyor = false;
        _espAktif = true;
        _bagliAgDurumu = "CimEnerji_Arslan ($hedefAdres)";
        _calismaSaniyesi = 0;
        _sonVeriZamani = DateTime.now();
        _durumMesaji = "ESP32 Bağlandı — Canlı telemetri akıyor";
      });

      soket.sink.add("DURUM_SOR");

      _wsSubscription = soket.stream.listen(
        (hamVeri) {
          if (!mounted || oturumId != _baglantiOturumId) return;
          _sonVeriZamani = DateTime.now();
          try {
            final veri = jsonDecode(hamVeri);
            setState(() {
              _espBagli = true;
              if (veri.containsKey('pil')) _gercekPil = (veri['pil'] as num).toInt();
              if (veri.containsKey('esp')) _espAktif = veri['esp'] == true;
              if (veri.containsKey('bts_sol')) _btsSolAktif = veri['bts_sol'] == true;
              if (veri.containsKey('bts_sag')) _btsSagAktif = veri['bts_sag'] == true;
              if (veri.containsKey('firca_su')) _fircaSuAktif = veri['firca_su'] == true;
              if (veri.containsKey('mod')) _espSurusModu = veri['mod'].toString();
              if (veri.containsKey('hiz')) _espHizKademesi = veri['hiz'].toString();
              _durumMesaji = "ESP32 Canlı Telemetri Aktif";
            });

            if (veri.containsKey('on_lazer') || veri.containsKey('arka_lazer')) {
              _lazerDurumuGuncelle(
                veri['on_lazer'] == true,
                veri['arka_lazer'] == true,
              );
            }
          } catch (_) {
            if (mounted && oturumId == _baglantiOturumId) {
              setState(() => _durumMesaji = "ESP32 Verisi: $hamVeri");
            }
          }
        },
        onDone: () {
          if (!mounted || oturumId != _baglantiOturumId) return;
          _tumSistemiSifirla("ESP32 bağlantısı kapandı");
        },
        onError: (_) {
          if (!mounted || oturumId != _baglantiOturumId) return;
          _tumSistemiSifirla("ESP32 iletişim hatası");
        },
      );
    } catch (_) {
      if (!mounted || oturumId != _baglantiOturumId) return;
      _tumSistemiSifirla("ESP32 yanıt vermedi. Telefon Wi-Fi'sinden CimEnerji_Arslan ağına bağlanın.");
    }
  }

  Future<void> _baglantiyiKes() async {
    await _eskiSoketiKapat();
    _tumSistemiSifirla("Bağlantı kullanıcı tarafından kesildi");
  }

  void _tumSistemiSifirla(String sebep) {
    if (!mounted) return;
    _sesDonguTimer?.cancel();
    _alarmPlayer.stop();
    setState(() {
      _espBagli = false;
      _baglaniyor = false;
      _bagliAgDurumu = "Bağlı Değil";
      _gercekPil = null;
      _espAktif = false;
      _btsSolAktif = false;
      _btsSagAktif = false;
      _fircaSuAktif = false;
      _onLazerAlarm = false;
      _arkaLazerAlarm = false;
      _espSurusModu = "DUR";
      _espHizKademesi = "";
      _durumMesaji = sebep;
    });
  }

  void _komutGonder(String komut) {
    if (!mounted) return;
    if (!_espBagli || _channel == null) {
      HapticFeedback.vibrate();
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("ESP32 Wi-Fi bağlantısı yok! '$komut' komutu gönderilemedi."),
          backgroundColor: SahaTema.uyariKirmizi,
          duration: const Duration(seconds: 2),
        ),
      );
      setState(() => _durumMesaji = "BAĞLANTI YOK: $komut engellendi");
      return;
    }

    try {
      _channel!.sink.add(komut);
      setState(() => _durumMesaji = "Emir gönderildi ➔ $komut (ESP32 onayı bekleniyor)");
    } catch (_) {
      _tumSistemiSifirla("Komut gönderilirken bağlantı koptu");
    }
  }

  void _ortakSurusKomutu(String hedefMod) {
    if (_espSurusModu == hedefMod) {
      _komutGonder("DUR");
    } else {
      _komutGonder(hedefMod);
    }
  }

  void _baglantiPenceresiAc() {
    if (_dialogAcik) return;
    _dialogAcik = true;
    _yerelAgIpKontrolEt(otomatikBaglan: false);

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final espAgindaMi = _telefonYerelIp.startsWith("192.168.4.");

          return AlertDialog(
            backgroundColor: SahaTema.kartYuzey,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: const BorderSide(color: SahaTema.kenarlik),
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("ESP32 Wi-Fi Bağlantısı",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: SahaTema.altinAcik)),
                IconButton(
                  icon: const Icon(Icons.refresh, color: SahaTema.aktifYesilKenar),
                  onPressed: () async {
                    await _yerelAgIpKontrolEt(otomatikBaglan: false);
                    if (_dialogAcik && mounted) setModalState(() {});
                  },
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: SahaTema.butonPasif,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: espAgindaMi ? SahaTema.aktifYesilKenar : SahaTema.altinOrta.withOpacity(0.5),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        espAgindaMi ? "Robot Wi-Fi Ağı Algılandı" : "Telefon Wi-Fi Durumu",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: espAgindaMi ? SahaTema.aktifYesilKenar : SahaTema.altinAcik,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text("Telefon IP: $_telefonYerelIp", style: const TextStyle(fontSize: 12, color: SahaTema.yaziAna)),
                      if (!espAgindaMi) ...[
                        const SizedBox(height: 4),
                        const Text(
                          "Telefonun üst Wi-Fi menüsünden 'CimEnerji_Arslan' (Şifre: 12345678) ağına bağlanıp aşağıdaki butona basın.",
                          style: TextStyle(fontSize: 11, color: SahaTema.yaziIkincil),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _ipController,
                  style: const TextStyle(fontSize: 13),
                  decoration: const InputDecoration(
                    labelText: "ESP32 WebSocket Adresi",
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.bolt, size: 18),
                    label: const Text("ESP32 Soketine Bağlan", style: TextStyle(fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SahaTema.aktifYesil,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      _espSoketineBaglan();
                    },
                  ),
                ),
                if (_espBagli) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.link_off, size: 16),
                      label: const Text("Bağlantıyı Kes"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: SahaTema.uyariKirmizi,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        _baglantiyiKes();
                      },
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    ).whenComplete(() {
      _dialogAcik = false;
    });
  }

  Widget _aslanMadalyonu() {
    return GestureDetector(
      onTap: _aslanLogoSec,
      child: Container(
        width: 62,
        height: 62,
        padding: const EdgeInsets.all(2.5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [SahaTema.altinAcik, SahaTema.altinOrta, SahaTema.altinKoyu],
          ),
          boxShadow: [
            BoxShadow(
              color: SahaTema.altinOrta.withOpacity(0.28),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: SahaTema.arkaPlan,
          ),
          child: ClipOval(
            child: _ozelAslanFoto != null
                ? Image.file(_ozelAslanFoto!, fit: BoxFit.cover)
                : CustomPaint(size: const Size(56, 56), painter: IhtisamliAslanPainter()),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF222836), SahaTema.kartYuzey],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: SahaTema.altinOrta.withOpacity(0.45), width: 1.2),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _aslanMadalyonu(),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                colors: [SahaTema.altinAcik, SahaTema.altinOrta, SahaTema.altinAcik],
                              ).createShader(bounds),
                              child: const Text(
                                "CİM ENERJİ",
                                style: TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.8,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Container(width: 18, height: 1.5, color: SahaTema.altinOrta),
                                const SizedBox(width: 6),
                                const Text(
                                  '“ASLAN” OTONOM SİSTEM',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.1,
                                    color: SahaTema.altinAcik,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: _baglaniyor
                                ? const SizedBox(
                                    width: 15,
                                    height: 15,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                  )
                                : const Icon(Icons.wifi, size: 17),
                            label: Text(
                              _baglaniyor ? "Bağlanıyor..." : (_espBagli ? "Bağlı" : "Bağlan"),
                              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _espBagli ? SahaTema.aktifYesil : SahaTema.butonPasif,
                              foregroundColor: SahaTema.yaziAna,
                              side: BorderSide(
                                color: _espBagli ? SahaTema.aktifYesilKenar : SahaTema.altinOrta.withOpacity(0.7),
                                width: 1.3,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
                            ),
                            onPressed: _baglaniyor ? null : _baglantiPenceresiAc,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: Icon(_kontrolSayfasi ? Icons.dashboard_rounded : Icons.gamepad_rounded, size: 17),
                            label: Text(
                              _kontrolSayfasi ? "Ana Ekran" : "Kontrol",
                              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _kontrolSayfasi ? SahaTema.aktifYesil : SahaTema.butonPasif,
                              foregroundColor: SahaTema.yaziAna,
                              side: BorderSide(
                                color: _kontrolSayfasi ? SahaTema.aktifYesilKenar : SahaTema.kenarlik,
                                width: 1.3,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
                            ),
                            onPressed: () => setState(() => _kontrolSayfasi = !_kontrolSayfasi),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Expanded(
                    child: _telemetriKutu(
                      "Pil Seviyesi",
                      (_espBagli && _gercekPil != null) ? "%$_gercekPil" : "-- %",
                      Icons.battery_charging_full,
                      (_espBagli && _gercekPil != null) ? SahaTema.aktifYesilKenar : SahaTema.yaziIkincil,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _telemetriKutu(
                      "Çalışma Süresi",
                      "${(_calismaSaniyesi ~/ 60).toString().padLeft(2, '0')}:${(_calismaSaniyesi % 60).toString().padLeft(2, '0')}",
                      Icons.timer_outlined,
                      _espBagli ? SahaTema.aktifYesilKenar : SahaTema.yaziIkincil,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Expanded(child: _kontrolSayfasi ? _kontrolSayfasiWidget() : _anaEkranWidget()),

              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                decoration: BoxDecoration(
                  color: SahaTema.kartYuzey,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                    color: _espBagli ? SahaTema.aktifYesilKenar.withOpacity(0.4) : SahaTema.kenarlik,
                  ),
                ),
                child: Text(
                  "Ağ: $_bagliAgDurumu  |  $_durumMesaji",
                  style: TextStyle(
                    fontSize: 11,
                    color: _espBagli ? SahaTema.aktifYesilKenar : SahaTema.altinAcik,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _telemetriKutu(String baslik, String deger, IconData ikon, Color renk) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: SahaTema.kartYuzey,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: SahaTema.kenarlik),
      ),
      child: Row(
        children: [
          Icon(ikon, color: renk, size: 25),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(baslik, style: const TextStyle(fontSize: 11, color: SahaTema.yaziIkincil, fontWeight: FontWeight.w600)),
              Text(deger, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: SahaTema.yaziAna)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _anaEkranWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: SahaTema.kartYuzey,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: SahaTema.kenarlik),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Robot Anlık Durum",
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: SahaTema.altinAcik)),
                  Text(
                    _espBagli ? "WI-FI CANLI" : "BAĞLI DEĞİL",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: _espBagli ? SahaTema.aktifYesilKenar : SahaTema.yaziIkincil,
                    ),
                  ),
                ],
              ),
              const Divider(color: SahaTema.kenarlik, height: 14),
              _durumSatiri("ESP32", _espAktif),
              const SizedBox(height: 7),
              _durumSatiri("BTS Sol Motor", _btsSolAktif),
              const SizedBox(height: 7),
              _durumSatiri("BTS Sağ Motor", _btsSagAktif),
              const SizedBox(height: 7),
              _durumSatiri("Fırça ve Su", _fircaSuAktif),
            ],
          ),
        ),

        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _fircaSuAktif ? SahaTema.aktifYesil : SahaTema.butonPasif,
                  foregroundColor: _espBagli ? SahaTema.yaziAna : SahaTema.yaziIkincil,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  side: BorderSide(
                    color: _fircaSuAktif ? SahaTema.aktifYesilKenar : SahaTema.kenarlik,
                    width: 1.4,
                  ),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _komutGonder("FIRCA_SU_BASLAT"),
                child: Text(
                  _fircaSuAktif ? "Fırça ve Su\n(Çalışıyor)" : "Fırça ve Su\nÇalıştır",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: SahaTema.butonPasif,
                  foregroundColor: _espBagli ? SahaTema.yaziAna : SahaTema.yaziIkincil,
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  side: BorderSide(color: SahaTema.uyariKirmizi.withOpacity(0.7)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _komutGonder("FIRCA_SU_DURDUR"),
                child: const Text(
                  "Fırça ve Su\nDurdur",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                ),
              ),
            ),
          ],
        ),

        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: SahaTema.kartYuzey,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: (_onLazerAlarm || _arkaLazerAlarm) ? const Color(0xFFF87171) : SahaTema.kenarlik,
              width: (_onLazerAlarm || _arkaLazerAlarm) ? 1.8 : 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(child: _lazerKutu("Ön Lazer", _onLazerAlarm)),
              const SizedBox(width: 10),
              Expanded(child: _lazerKutu("Arka Lazer", _arkaLazerAlarm)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _lazerKutu(String baslik, bool alarmVar) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: alarmVar ? SahaTema.uyariKirmizi : SahaTema.butonPasif,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: alarmVar ? const Color(0xFFFCA5A5) : SahaTema.kenarlik,
          width: alarmVar ? 2 : 1,
        ),
      ),
      child: Column(
        children: [
          Text(baslik, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: SahaTema.yaziAna)),
          const SizedBox(height: 3),
          Text(
            !_espBagli
                ? "ESP32 Bekleniyor"
                : (alarmVar ? "ALGILADI! (TÜÜ TÜÜ TÜÜ)" : "Normal"),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: !_espBagli ? SahaTema.yaziIkincil : (alarmVar ? const Color(0xFFFEF08A) : SahaTema.aktifYesilKenar),
            ),
          ),
        ],
      ),
    );
  }

  Widget _durumSatiri(String isim, bool aktifMi) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("$isim  ➔", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: SahaTema.yaziAna)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: aktifMi ? SahaTema.aktifYesil.withOpacity(0.35) : SahaTema.butonPasif,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: aktifMi ? SahaTema.aktifYesilKenar : SahaTema.kenarlik),
          ),
          child: Text(
            aktifMi ? "Çalışıyor" : "Çalışmıyor",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: aktifMi ? SahaTema.aktifYesilKenar : SahaTema.yaziIkincil,
            ),
          ),
        ),
      ],
    );
  }

  Widget _kontrolSayfasiWidget() {
    bool devamAktif = _espSurusModu == "OTONOM";
    bool ortakIleriAktif = _espSurusModu == "ORTAK_ILERI";
    bool ortakGeriAktif = _espSurusModu == "ORTAK_GERI";

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: SahaTema.uyariKirmizi,
                  foregroundColor: SahaTema.yaziAna,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _komutGonder("STOP"),
                child: const Text("STOP", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: devamAktif ? SahaTema.aktifYesil : SahaTema.butonPasif,
                  foregroundColor: _espBagli ? SahaTema.yaziAna : SahaTema.yaziIkincil,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: devamAktif ? SahaTema.aktifYesilKenar : SahaTema.kenarlik, width: 1.4),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _komutGonder("DEVAM_BASLAT"),
                child: Text(
                  devamAktif ? "Devam (Aktif)" : "Devam",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),

        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: SahaTema.kartYuzey,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: SahaTema.kenarlik),
                ),
                child: Column(
                  children: [
                    const Text("Sol Motor",
                        style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: SahaTema.altinAcik)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _motorButon("İleri", Icons.arrow_drop_up_rounded, "SOL_ILERI", true),
                        const SizedBox(width: 6),
                        _motorButon("Geri", Icons.arrow_drop_down_rounded, "SOL_GERI", false),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: SahaTema.kartYuzey,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: SahaTema.kenarlik),
                ),
                child: Column(
                  children: [
                    const Text("Sağ Motor",
                        style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: SahaTema.altinAcik)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _motorButon("İleri", Icons.arrow_drop_up_rounded, "SAG_ILERI", true),
                        const SizedBox(width: 6),
                        _motorButon("Geri", Icons.arrow_drop_down_rounded, "SAG_GERI", false),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          decoration: BoxDecoration(
            color: SahaTema.kartYuzey,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: SahaTema.kenarlik),
          ),
          child: Column(
            children: [
              const Text("Ortak Buton",
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: SahaTema.yaziIkincil)),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ortakIleriAktif ? SahaTema.aktifYesil : SahaTema.butonPasif,
                    foregroundColor: _espBagli ? SahaTema.yaziAna : SahaTema.yaziIkincil,
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    side: BorderSide(color: ortakIleriAktif ? SahaTema.aktifYesilKenar : SahaTema.kenarlik),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                    ),
                  ),
                  onPressed: () => _ortakSurusKomutu("ORTAK_ILERI"),
                  child: Column(
                    children: [
                      const Icon(Icons.keyboard_arrow_up_rounded, size: 24),
                      Text(ortakIleriAktif ? "İleri (Aktif)" : "İleri",
                          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 4),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ortakGeriAktif ? SahaTema.aktifYesil : SahaTema.butonPasif,
                    foregroundColor: _espBagli ? SahaTema.yaziAna : SahaTema.yaziIkincil,
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    side: BorderSide(color: ortakGeriAktif ? SahaTema.aktifYesilKenar : SahaTema.kenarlik),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
                    ),
                  ),
                  onPressed: () => _ortakSurusKomutu("ORTAK_GERI"),
                  child: Column(
                    children: [
                      Text(ortakGeriAktif ? "Geri (Aktif)" : "Geri",
                          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                      const Icon(Icons.keyboard_arrow_down_rounded, size: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        Row(
          children: [
            _hizButonu("Hız Max", "MAX"),
            const SizedBox(width: 8),
            _hizButonu("Hız Orta", "ORTA"),
            const SizedBox(width: 8),
            _hizButonu("Hız Düşük", "DUSUK"),
          ],
        ),
      ],
    );
  }

  Widget _motorButon(String etiket, IconData ikon, String komut, bool ustOk) {
    bool aktif = _espSurusModu == komut;
    return Expanded(
      child: GestureDetector(
        onTapDown: (_) => _komutGonder(komut),
        onTapUp: (_) => _komutGonder("DUR"),
        onTapCancel: () => _komutGonder("DUR"),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: aktif ? SahaTema.aktifYesil : SahaTema.butonPasif,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: aktif ? SahaTema.aktifYesilKenar : SahaTema.kenarlik),
          ),
          child: Column(
            children: [
              if (ustOk) Icon(ikon, size: 22, color: _espBagli ? SahaTema.aktifYesilKenar : SahaTema.yaziIkincil),
              Text(
                etiket,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  color: _espBagli ? SahaTema.yaziAna : SahaTema.yaziIkincil,
                ),
              ),
              if (!ustOk) Icon(ikon, size: 22, color: _espBagli ? SahaTema.altinAcik : SahaTema.yaziIkincil),
            ],
          ),
        ),
      ),
    );
  }

  Widget _hizButonu(String etiket, String kod) {
    bool aktif = _espBagli && _espHizKademesi == kod;
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: aktif ? SahaTema.aktifYesil : SahaTema.butonPasif,
          foregroundColor: _espBagli ? SahaTema.yaziAna : SahaTema.yaziIkincil,
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: BorderSide(color: aktif ? SahaTema.aktifYesilKenar : SahaTema.kenarlik),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () => _komutGonder("HIZ_$kod"),
        child: Text(etiket, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
      ),
    );
  }
}
