import 'package:fh_1/configs/app_config.dart';
import 'package:fh_1/models/product_mode.dart';
import 'package:http/http.dart' as http;

class ProductService{
  Future<List<ProductModel>>fetchProductData() async{
    var url = Uri.https(AppConfig().baseUrl, AppConfig().product);
    var response = await http.get(url);
    if( response.statusCode== 200){
      List<ProductModel> listproduct = productModelFromJson(response.body);
      return listproduct;
    }
    else{
      return[];
    }
  }
}