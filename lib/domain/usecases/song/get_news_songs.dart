import 'package:dartz/dartz.dart';
import 'package:s_tunes/core/usecase/usecase.dart';
import 'package:s_tunes/domain/repository/song/song.dart';
import 'package:s_tunes/service_locator.dart';



class GetNewsSongsUseCase implements UseCase<Either,dynamic> {

  @override
  Future<Either> call({params}) async{
    return await sl<SongsRepository>().getNewsSongs();
  }
}