import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

enum MarchivePictureAssetType { google, marchiveCharacter }

class MarchivePictureAsset extends StatelessWidget {
  final MarchivePictureAssetType assetType;
  const MarchivePictureAsset({super.key, required this.assetType});

  @override
  Widget build(BuildContext context) {
    switch (assetType) {
      case MarchivePictureAssetType.google:
        return SvgPicture.asset('assets/icons/google.svg');
      case MarchivePictureAssetType.marchiveCharacter:
        return Image.asset(
          'assets/images/marchive_character.png',
          fit: BoxFit.cover,
        );
    }
  }
}
