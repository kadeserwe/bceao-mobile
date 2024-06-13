import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:scan/scan.dart';

import '../../../../core/assets.dart';
import '../../../../core/di.dart';
import '../../../../core/router.dart';
import '../../../../core/theme.dart';
import '../../domain/models/qrcode_decode_error.dart';
import '../bloc/qrcode_scan/qrcode_scan_bloc.dart';
import '../bloc/qrcode_scan/qrcode_scan_event.dart';
import '../bloc/qrcode_scan/qrcode_scan_state.dart';
import 'qrcode_switch_btn.dart';

class QrcodeScanPage extends StatelessWidget {
  const QrcodeScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    //
    AppLocalizations traductions = AppLocalizations.of(context)!;

    ScanController controller = ScanController();

    // Pour decoder un qrcode scanné ou selectionné
    QrcodeScanBloc qrcodeScanBloc = QrcodeScanBloc(Di.getQrcodeInputPort());

    //
    double hauteur = MediaQuery.of(context).size.height;
    double textPos = hauteur / 5;
    //
    return BlocProvider<QrcodeScanBloc>(
      create: (_) => qrcodeScanBloc,
      child: BlocConsumer<QrcodeScanBloc, QrcodeScanState>(
        bloc: qrcodeScanBloc,
        builder: (context, state) {
          return Scaffold(
            extendBody: true,
            body: Stack(
              children: <Widget>[
                // Scan area
                ScanView(
                  controller: controller,
                  // custom scan area, if set to 1.0, will scan full area
                  scanAreaScale: .7,
                  scanLineColor: Colors.white,
                  onCapture: (data) {
                    controller.pause();
                    qrcodeScanBloc.add(QrcodeScanDecodeEvent(data));
                  },
                ),
                // Close Btn
                Positioned(
                  top: 45,
                  left: 5,
                  child: IconButton(
                    onPressed: () {
                      controller.pause();
                      AppRouter.pop(context);
                    },
                    icon: const Icon(Icons.close),
                    color: Colors.white,
                  ),
                ),
                // Indication
                Positioned(
                  bottom: textPos,
                  right: 48,
                  left: 48,
                  child: Text(
                    traductions.qrcodeScanPageMessage,
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(color: Themer.whiteColor),
                  ),
                )
              ],
            ),
            bottomNavigationBar: Container(
              margin:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
              height: 64,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Icon flash
                  FloatingActionButton(
                    onPressed: () => controller.toggleTorchMode(),
                    elevation: 0,
                    heroTag: "flash",
                    child:
                        Image.asset(Images.iconsFlash, width: 24, height: 24),
                  ),
                  const SizedBox(width: 16),
                  // Switch btn: Scan - Mon code
                  Expanded(
                    child: QrcodeSwitchBtn(
                      cardBgColor: const Color(0xFF151413),
                      items: [
                        // Scan
                        QrcodeBtnItem(
                          text: traductions.qrcodePageBtnScan,
                          textColor: Theme.of(context).colorScheme.onBackground,
                          btnColor: Theme.of(context).colorScheme.background,
                          action: () {},
                        ),
                        // Mon code
                        QrcodeBtnItem(
                          text: traductions.qrcodePageBtnMonCode,
                          textColor: Theme.of(context).colorScheme.background,
                          btnColor: Colors.transparent,
                          action: () {
                            controller.pause();
                            AppRouter.push(context, AppRouter.qrcodeShow);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Icon Galery
                  FloatingActionButton(
                    onPressed: () async {
                      // On met la camera en pause
                      controller.pause();
                      // Alors on ouvre la galerie photo
                      qrcodeScanBloc.add(const QrcodeScanSelectEvent());
                    },
                    elevation: 0,
                    heroTag: "galery",
                    child:
                        Image.asset(Images.iconsGalerie, width: 24, height: 24),
                  ),
                ],
              ),
            ),
          );
        },
        listenWhen: (previous, current) =>
            current is QrcodeScanSuccessState ||
            current is QrcodeScanErrorState,
        listener: (context, state) {
          //
          if (state is QrcodeScanSuccessState) {
            // Afficher formulaire saisie montant
            controller.pause();

            AppRouter.pushReplacement(
              context,
              AppRouter.qrcodeTransactionSend,
              params: state.data,
            );
          } //
          else if (state is QrcodeScanErrorState) {
            //
            controller.pause();

            // Afficher message d'erreur
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(_getErrorMessage(
                  state.error,
                  context,
                  traductions,
                )),
              ),
            );

            // Reprenez le flux de la caméra et le scanner.
            controller.resume();
          }
        },
      ),
    );
  }

  String _getErrorMessage(
    QrCodeDecodeError error,
    BuildContext context,
    AppLocalizations traductions,
  ) {
    if (error == QrCodeDecodeError.notQrImage) {
      return traductions.qrcodeDecodeErrorNotQrImage;
    } else if (error == QrCodeDecodeError.invalidAlias) {
      return traductions.qrcodeDecodeErrorInvalideAlias;
    } else {
      return traductions.qrcodeDecodeErrorInvalideFormat;
    }
  }
}
