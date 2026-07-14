import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

enum MarchivePictureAssetType { google }

class MarchivePictureAsset extends StatelessWidget {
  final MarchivePictureAssetType assetType;
  const MarchivePictureAsset({super.key, required this.assetType});

  @override
  Widget build(BuildContext context) {
    switch (assetType) {
      case MarchivePictureAssetType.google:
        return SvgPicture.asset('assets/icons/logos/google.svg');
    }
  }
}
