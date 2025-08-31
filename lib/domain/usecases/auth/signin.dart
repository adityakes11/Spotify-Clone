import 'package:dartz/dartz.dart';
import 'package:s_tunes/core/usecase/usecase.dart';
import 'package:s_tunes/data/models/auth/signin_user_req.dart';
import 'package:s_tunes/domain/repository/auth/auth.dart';


import '../../../service_locator.dart';

class SigninUseCase implements UseCase<Either,SigninUserReq> {


  @override
  Future<Either> call({SigninUserReq ? params}) async {
    return sl<AuthRepository>().signin(params!);
  }

}