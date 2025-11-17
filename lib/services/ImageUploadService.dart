import 'package:image_picker/image_picker.dart';
import 'package:cloudinary_public/cloudinary_public.dart';

class ImageUploadService {

  // 1. Inicialize o Cloudinary com suas credenciais
  //    (NÃO PRECISA DE API SECRET!)
  final cloudinary = CloudinaryPublic(
    'dnuskoo6b',      // Cole seu Cloud Name aqui
    'vopec_mobile', // Cole seu Upload Preset Name aqui
  );

  // 2. Função para pegar a imagem e fazer o upload
  Future<String?> pickAndUploadImage() async {

    // Pegar a imagem da galeria
    final imagePicker = ImagePicker();
    final XFile? image = await imagePicker.pickImage(source: ImageSource.gallery);

    if (image == null) {
      // Usuário cancelou a seleção
      return null;
    }

    try {
      // 3. Fazer o upload do arquivo
      CloudinaryResponse response = await cloudinary.uploadFile(
        CloudinaryFile.fromFile(
          image.path, // O caminho do arquivo no dispositivo
          resourceType: CloudinaryResourceType.Image,
        ),
      );

      // 4. Obter a URL da imagem
      print('Upload bem-sucedido! URL: ${response.secureUrl}');
      return response.secureUrl;

    } on CloudinaryException catch (e) {
      print('Erro no upload: ${e.message}');
      return null;
    }
  }
}