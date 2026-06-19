// ignore_for_file: depend_on_referenced_packages // Adicionado para imports de pacotes

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '/backend/schema/structs/index.dart'; // Importa sua PedidosStruct
import 'flutter_flow/flutter_flow_util.dart'; // Para o dateTimeFormat

class NotificationService {
  // Instância singleton
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() => _instance;

  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    // Inicializa as configurações de fuso horário
    await _configureLocalTimeZone();

    // Configurações Android
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    // Configurações iOS (pode ser necessário se for usar em iOS no futuro)
    const DarwinInitializationSettings initializationSettingsIOS =
    DarwinInitializationSettings();

    const InitializationSettings initializationSettings =
    InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  // ...
  // ...
  Future<void> _configureLocalTimeZone() async {
    tz.initializeTimeZones();

    // --- CORREÇÃO (MÉTODO DE EXTRAÇÃO) ---
    // Como estamos a ter problemas em encontrar a propriedade correta,
    // vamos extrair o nome do fuso horário diretamente da sua representação em String,
    // que vimos no log de erro.

    // 1. Pega o objeto
    final timeZoneInfo = await FlutterTimezone.getLocalTimezone();

    // 2. Converte para string (Ex: "TimezoneInfo(America/Sao_Paulo, ...)")
    final String timeZoneInfoString = timeZoneInfo.toString();

    // 3. Extrai o nome IANA
    String timeZoneName;
    try {
      // Separa em "TimezoneInfo" e "America/Sao_Paulo, ...)"
      final String namePart = timeZoneInfoString.split('(')[1];
      // Separa em "America/Sao_Paulo" e " ...)"
      timeZoneName = namePart.split(',')[0];
    } catch (e) {
      // Se a extração falhar, usa um fuso horário padrão (fallback)
      print('Falha ao extrair fuso horário, usando America/Sao_Paulo como padrão: $e');
      timeZoneName = 'America/Sao_Paulo';
    }
    // --- FIM DA CORREÇÃO ---

    tz.setLocalLocation(tz.getLocation(timeZoneName));
  }
// ...


// ...

  // Pedir permissão no Android 13+
  Future<void> requestPermissions() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    if (await Permission.notification.isDenied) {
      await Permission.notification.request();
    }
  }

  // Função principal para AGENDAR
  Future<void> scheduleDeliveryNotifications(PedidosStruct pedido) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    if (pedido.dataEntrega == null) {
      return; // Não agenda se não há data
    }

    // Gerar IDs únicos para as duas notificações deste pedido
    final int baseId = '${pedido.nmCliente}${pedido.dataRecebido.toString()}'
        .hashCode.abs();
    final int idDiaEntrega = baseId %
        2147483640; // Limita o ID para caber em 32-bit
    final int idDiaAnterior = idDiaEntrega + 1; // ID previsível

    final String dataFormatada =
    dateTimeFormat("d/M/y", pedido.dataEntrega);
    final String title = 'Lembrete de Entrega!';
    final String bodyDia =
        'A entrega para ${pedido
        .nmCliente} está marcada para HOJE (${dataFormatada}).';
    final String bodyAnterior =
        'A entrega para ${pedido
        .nmCliente} está marcada para AMANHÃ (${dataFormatada}).';

    // 1. Agendar para o DIA da entrega (ex: 9h da manhã)
    final tz.TZDateTime dataEntrega = tz.TZDateTime(
      tz.local,
      pedido.dataEntrega!.year,
      pedido.dataEntrega!.month,
      pedido.dataEntrega!.day,
      9, // 09:00 da manhã
    );

    // Só agenda se a data for no futuro
    if (dataEntrega.isAfter(tz.TZDateTime.now(tz.local))) {
      await _scheduleNotification(
        id: idDiaEntrega,
        title: title,
        body: bodyDia,
        scheduledDate: dataEntrega,
      );
    }

    // 2. Agendar para o DIA ANTERIOR (ex: 18h da tarde)
    final tz.TZDateTime dataAnterior = tz.TZDateTime(
      tz.local,
      pedido.dataEntrega!.year,
      pedido.dataEntrega!.month,
      pedido.dataEntrega!.day,
      18, // 18:00
    ).subtract(Duration(days: 1)); // Subtrai 1 dia

    // Só agenda se a data for no futuro
    if (dataAnterior.isAfter(tz.TZDateTime.now(tz.local))) {
      await _scheduleNotification(
        id: idDiaAnterior,
        title: title,
        body: bodyAnterior,
        scheduledDate: dataAnterior,
      );
    }
  }

  // Função principal para CANCELAR
  Future<void> cancelDeliveryNotifications(PedidosStruct pedido) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    // Cancela os dois IDs previsíveis
    final int baseId = '${pedido.nmCliente}${pedido.dataRecebido.toString()}'
        .hashCode.abs();
    final int idDiaEntrega = baseId % 2147483640;
    final int idDiaAnterior = idDiaEntrega + 1;

    try {
      await _flutterLocalNotificationsPlugin.cancel(idDiaEntrega);
      await _flutterLocalNotificationsPlugin.cancel(idDiaAnterior);
    } catch (e) {
      print('Erro ao cancelar notificações: $e');
    }
  }

  // Função 'helper' interna para agendar
  // O '_' antes do nome torna o método 'privado' para esta classe
  Future<void> _scheduleNotification({
    required int id,
    required String title,
    required String body,
    required tz.TZDateTime scheduledDate,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'channel_id_pedidos',
      'Lembretes de Pedidos',
      channelDescription: 'Canal para notificações de entrega de pedidos.',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
    );

    const details = NotificationDetails(android: androidDetails);

    try {
      await _flutterLocalNotificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        scheduledDate,
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dateAndTime,
      );
    } catch (e) {
      print('Erro ao agendar notificação: $e');
    }
  }
}