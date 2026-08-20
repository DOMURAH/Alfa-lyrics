import 'package:flutter/material.dart';
import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/data/services/notification_service.dart';
import 'package:flutter_premium_app/data/services/settings_service.dart';
import 'package:flutter_premium_app/presentation/widgets/premium_glass_card.dart';
import 'package:animate_do/animate_do.dart';
import 'dart:developer' as developer;

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  // Source de vérité UI: on ne relit jamais SettingsService pendant un toggle.
  // Les changements sont persistés puis la planification est faite à partir des valeurs UI.
  bool enableReminders = true;
  bool enableDaily = true;

  bool enableWeekly = false;
  TimeOfDay selectedTime = const TimeOfDay(hour: 8, minute: 0);

  @override
  void initState() {
    super.initState();
    enableReminders = SettingsService.areNotificationsEnabled();
    enableDaily = SettingsService.isDailyReminderEnabled();
    selectedTime = TimeOfDay(
      hour: SettingsService.getNotificationHour(),
      minute: SettingsService.getNotificationMinute(),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      // Sync initial schedule from persisted values already loaded into UI state.
      await _syncReminderFromSettings();
      _showInfoSnack();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.deepBlack, AppColors.nightGray],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInDown(
                child: const Text('Notifications',
                    style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
              ),
              const SizedBox(height: 14),
              FadeIn(
                child: const Text(
                  'Rappels intelligents pour votre apprentissage',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    PremiumGlassCard(
                      borderRadius: BorderRadius.circular(20),
                      blur: 18,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Autorisation système',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Autorisez les notifications système pour recevoir les rappels sur votre téléphone.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: () async {
                              final granted = await NotificationService.instance
                                  .requestPermissions();
                              if (!mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    granted
                                        ? 'Autorisation ouverte. Vous pouvez maintenant recevoir les rappels.'
                                        : 'L’autorisation n’a pas pu être demandée.',
                                  ),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                            icon: const Icon(Icons.lock_open),
                            label: const Text('Autoriser les notifications'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.iceCyan,
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildSectionTitle('Paramètres généraux'),
                    const SizedBox(height: 12),
                    PremiumGlassCard(
                      borderRadius: BorderRadius.circular(20),
                      blur: 18,
                      padding: const EdgeInsets.all(16),
                      child: SwitchListTile(
                        title: const Text('Activer les rappels',
                            style: TextStyle(color: Colors.white)),
                        subtitle: const Text('Recevez des rappels intelligents',
                            style:
                                TextStyle(color: Colors.white54, fontSize: 12)),
                        value: enableReminders,
                        onChanged: (v) async {
                          setState(() => enableReminders = v);
                          await SettingsService.saveNotificationsEnabled(v);
                          await _syncReminderFromSettings();
                        },
                        activeThumbColor: AppColors.iceCyan,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildSectionTitle('Rappels'),
                    const SizedBox(height: 12),
                    PremiumGlassCard(
                      borderRadius: BorderRadius.circular(20),
                      blur: 18,
                      padding: const EdgeInsets.all(16),
                      child: SwitchListTile(
                        title: const Text('Rappel quotidien',
                            style: TextStyle(color: Colors.white)),
                        subtitle: const Text('Chaque jour à 09:00',
                            style:
                                TextStyle(color: Colors.white54, fontSize: 12)),
                        value: enableDaily,
                        onChanged: (v) async {
                          setState(() => enableDaily = v);
                          await SettingsService.saveDailyReminderEnabled(v);
                          await _syncReminderFromSettings();
                        },
                        activeThumbColor: AppColors.iceCyan,
                      ),
                    ),
                    const SizedBox(height: 12),
                    PremiumGlassCard(
                      borderRadius: BorderRadius.circular(20),
                      blur: 18,
                      padding: const EdgeInsets.all(16),
                      child: ListTile(
                        title: const Text('Sélectionner l’heure du rappel',
                            style: TextStyle(color: Colors.white)),
                        subtitle: Text(
                            'Rappel programmé à ${selectedTime.format(context)}',
                            style: const TextStyle(
                                color: Colors.white54, fontSize: 12)),
                        trailing: const Icon(Icons.access_time,
                            color: AppColors.iceCyan),
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: selectedTime,
                          );
                          if (picked != null) {
                            setState(() => selectedTime = picked);
                            await SettingsService.saveNotificationHour(
                                picked.hour);
                            await SettingsService.saveNotificationMinute(
                                picked.minute);
                            await _syncReminderFromSettings();
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    PremiumGlassCard(
                      borderRadius: BorderRadius.circular(20),
                      blur: 18,
                      padding: const EdgeInsets.all(16),
                      child: SwitchListTile(
                        title: const Text('Rappel hebdomadaire',
                            style: TextStyle(color: Colors.white)),
                        subtitle: const Text('Chaque lundi à 10:00',
                            style:
                                TextStyle(color: Colors.white54, fontSize: 12)),
                        value: enableWeekly,
                        onChanged: (v) => setState(() => enableWeekly = v),
                        activeThumbColor: AppColors.iceCyan,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildSectionTitle('Informations'),
                    const SizedBox(height: 12),
                    PremiumGlassCard(
                      borderRadius: BorderRadius.circular(20),
                      blur: 18,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Test de notification',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton.icon(
                            onPressed: () async {
                              await NotificationService.instance
                                  .showTestNotification();
                              if (!mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content:
                                      Text('Notification de test envoyée.'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            icon: const Icon(Icons.notifications_active),
                            label: const Text('Envoyer maintenant'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.iceCyan,
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    PremiumGlassCard(
                      borderRadius: BorderRadius.circular(20),
                      blur: 18,
                      padding: const EdgeInsets.all(16),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'À propos des rappels',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Les rappels intelligents vous aident à rester engagé dans votre apprentissage en vous proposant des notifications au moment optimal.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Vous pouvez désactiver ou personnaliser les rappels à tout moment selon vos préférences.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () async {
                        await SettingsService.saveNotificationHour(
                            selectedTime.hour);
                        await SettingsService.saveNotificationMinute(
                            selectedTime.minute);
                        developer.log(
                          "SAVE -> enableReminders=$enableReminders | enableDaily=$enableDaily | selectedTime=${selectedTime.hour}:${selectedTime.minute}",
                          name: "NotificationsPage",
                        );
                        await _syncReminderFromSettings();

                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                'Paramètres sauvegardés et planifiés avec succès !'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.iceCyan,
                        foregroundColor: Colors.black,
                        minimumSize: const Size(double.infinity, 56),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 4,
                      ),
                      child: const Text(
                        'Sauvegarder',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Backward-compat shim: UI code used to call _scheduleReminder().
  // Keep a single reliable flow to sync scheduling from persisted settings.
  Future<void> _scheduleReminder() async {
    await _syncReminderFromSettings();
  }

  Future<void> _syncReminderFromSettings() async {
    // Pas de relit pendant un toggle: on utilise l’état UI courant (source de vérité).
    // Cela évite un override de state dû à une lecture SharedPreferences trop tôt.
    final bool remindersEnabled = enableReminders;
    final bool dailyEnabled = enableDaily;

    developer.log(
      "_syncReminderFromSettings() remindersEnabled=$remindersEnabled dailyEnabled=$dailyEnabled selectedTime=${selectedTime.hour}:${selectedTime.minute}",
      name: "NotificationsPage",
    );

    await NotificationService.instance.syncDailyReminder(
      remindersEnabled: remindersEnabled,
      dailyEnabled: dailyEnabled,
      time: selectedTime,
      title: 'Temps d’étude',
      body: 'C’est le moment de reprendre votre apprentissage.',
    );
  }

  Future<void> _showInfoSnack() async {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content:
            Text('Les rappels seront envoyés avec le son système par défaut.'),
        duration: Duration(seconds: 3),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
