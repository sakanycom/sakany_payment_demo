import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:uuid/uuid.dart';
import '../core/constants/app_constants.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final Uuid _uuid = const Uuid();
  
  // Upload property image
  Future<String> uploadPropertyImage(File imageFile, String propertyId) async {
    try {
      // Compress image
      final compressedFile = await _compressImage(imageFile);
      
      // Generate unique filename
      final fileName = '${_uuid.v4()}.jpg';
      final path = 'properties/$propertyId/$fileName';
      
      // Upload to Firebase Storage
      final ref = _storage.ref().child(path);
      await ref.putFile(compressedFile);
      
      // Get download URL
      final downloadUrl = await ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      throw Exception('Error uploading property image: $e');
    }
  }
  
  // Upload profile image
  Future<String> uploadProfileImage(File imageFile, String userId) async {
    try {
      // Compress image
      final compressedFile = await _compressImage(imageFile);
      
      // Generate path
      final path = 'users/$userId/profile.jpg';
      
      // Upload to Firebase Storage
      final ref = _storage.ref().child(path);
      await ref.putFile(compressedFile);
      
      // Get download URL
      final downloadUrl = await ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      throw Exception('Error uploading profile image: $e');
    }
  }
  
  // Upload multiple images
  Future<List<String>> uploadMultipleImages(
    List<File> imageFiles,
    String folder,
  ) async {
    try {
      final List<String> urls = [];
      
      for (final imageFile in imageFiles) {
        // Compress image
        final compressedFile = await _compressImage(imageFile);
        
        // Generate unique filename
        final fileName = '${_uuid.v4()}.jpg';
        final path = '$folder/$fileName';
        
        // Upload to Firebase Storage
        final ref = _storage.ref().child(path);
        await ref.putFile(compressedFile);
        
        // Get download URL
        final downloadUrl = await ref.getDownloadURL();
        urls.add(downloadUrl);
      }
      
      return urls;
    } catch (e) {
      throw Exception('Error uploading images: $e');
    }
  }
  
  // Delete file
  Future<void> deleteFile(String fileUrl) async {
    try {
      final ref = _storage.refFromURL(fileUrl);
      await ref.delete();
    } catch (e) {
      throw Exception('Error deleting file: $e');
    }
  }
  
  // Delete multiple files
  Future<void> deleteMultipleFiles(List<String> fileUrls) async {
    try {
      for (final url in fileUrls) {
        await deleteFile(url);
      }
    } catch (e) {
      throw Exception('Error deleting files: $e');
    }
  }
  
  // Compress image
  Future<File> _compressImage(File file) async {
    try {
      final filePath = file.absolute.path;
      final lastIndex = filePath.lastIndexOf('.');
      final outPath = '${filePath.substring(0, lastIndex)}_compressed.jpg';
      
      final result = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        outPath,
        quality: AppConstants.imageQuality,
        minWidth: 1920,
        minHeight: 1080,
      );
      
      return File(result!.path);
    } catch (e) {
      // If compression fails, return original file
      return file;
    }
  }
}
