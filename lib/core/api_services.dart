// Execute no terminal "flutter pub add http" para instalar o pacote http
import "dart:convert";

import "package:http/http.dart" as http;
import "via_cep_model.dart";

class ApiServices {
  static Future<ViaCepModel?> getCEP({ String cep = "" }) async {
    String endpoint = "https://viacep.com.br/ws/$cep/json";
    final resposta = await http.get(Uri.parse(endpoint));
    if (resposta.statusCode == 200) {
      return ViaCepModel.fromJson(jsonDecode(resposta.body));
    } else {
      return null;
    }
  }
}