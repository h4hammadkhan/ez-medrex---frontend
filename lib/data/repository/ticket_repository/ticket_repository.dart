import 'package:ez_medrex/data/network/network_api_service.dart';
import 'package:ez_medrex/res/app_url/app_url.dart';
import 'package:image_picker/image_picker.dart';

class TicketRepository {
  final _network = NetworkApiService();

  Future<dynamic> createTicket(var data, XFile file) async {
    dynamic response = await _network.postMultiPartWithHeaderAndFiles(
      AppUrl.createTicket,
      data,
      file,
    );
    return response;
  }
}
