import 'dart:convert';
import 'package:cryptography/cryptography.dart';
import 'package:mess_ledger/core/security/hash_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CreatorSignature {
  const CreatorSignature({
    required this.algorithm,
    required this.publicKeyBase64,
    required this.fingerprint,
    required this.signatureBase64,
  });

  final String algorithm;
  final String publicKeyBase64;
  final String fingerprint;
  final String signatureBase64;

  Map<String, Object?> toJson() => {
        'algorithm': algorithm,
        'public_key': publicKeyBase64,
        'fingerprint': fingerprint,
        'signature': signatureBase64,
      };
}

/// Manages local Ed25519 menu-signing keys.
/// Keys remain on this device in app-private storage; recipients can inspect
/// the creator's public key fingerprint to distinguish sender continuity from
/// basic SHA-256 payload integrity.
class SigningService {
  SigningService(this._prefs);

  final SharedPreferences _prefs;
  static const _kSeedKey = 'ed25519_creator_seed_b64';
  static final Ed25519 _ed25519 = Ed25519();

  Future<SimpleKeyPair> _getOrCreateKeyPair() async {
    final existing = _prefs.getString(_kSeedKey);
    if (existing != null && existing.isNotEmpty) {
      final seed = base64Decode(existing);
      if (seed.length == 32) {
        return _ed25519.newKeyPairFromSeed(seed);
      }
    }
    final pair = await _ed25519.newKeyPair();
    final seed = await pair.extractPrivateKeyBytes();
    await _prefs.setString(_kSeedKey, base64Encode(seed));
    return pair;
  }

  Future<String> getCreatorFingerprint() async {
    final pair = await _getOrCreateKeyPair();
    final pub = await pair.extractPublicKey();
    return fingerprintForPublicKey(pub.bytes);
  }

  static String fingerprintForPublicKey(List<int> publicKeyBytes) {
    final hex = HashUtils.sha256Bytes(publicKeyBytes).toUpperCase();
    return '${hex.substring(0, 4)}-${hex.substring(4, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}';
  }

  Future<CreatorSignature> signPayloadDigest(String sha256Hex) async {
    final pair = await _getOrCreateKeyPair();
    final pub = await pair.extractPublicKey();
    final signature = await _ed25519.sign(
      utf8.encode(sha256Hex),
      keyPair: pair,
    );
    return CreatorSignature(
      algorithm: 'Ed25519',
      publicKeyBase64: base64Encode(pub.bytes),
      fingerprint: fingerprintForPublicKey(pub.bytes),
      signatureBase64: base64Encode(signature.bytes),
    );
  }

  static Future<bool> verifyPayloadDigest({
    required String sha256Hex,
    required String publicKeyBase64,
    required String signatureBase64,
  }) async {
    try {
      final pubBytes = base64Decode(publicKeyBase64);
      final sigBytes = base64Decode(signatureBase64);
      if (pubBytes.length != 32 || sigBytes.length != 64) {
        return false;
      }
      final pubKey = SimplePublicKey(pubBytes, type: KeyPairType.ed25519);
      return await _ed25519.verify(
        utf8.encode(sha256Hex),
        signature: Signature(sigBytes, publicKey: pubKey),
      );
    } catch (_) {
      return false;
    }
  }
}
