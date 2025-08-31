import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:s_tunes/domain/entities/song/song.dart';
import 'package:s_tunes/domain/usecases/song/get_favorite_songs.dart';
import 'package:s_tunes/presentation/profile/bloc/favorite_songs_state.dart';
import 'package:s_tunes/service_locator.dart';


class FavoriteSongsCubit extends Cubit<FavoriteSongsState> {
  FavoriteSongsCubit() : super(FavoriteSongsLoading());


  List<SongEntity> favoriteSongs = [];

  Future<void> getFavoriteSongs() async {

    var result  = await sl<GetFavoriteSongsUseCase>().call();

    result.fold(
            (l){
          emit(
              FavoriteSongsFailure()
          );
        },
            (r){
          favoriteSongs = r;
          emit(
              FavoriteSongsLoaded(favoriteSongs: favoriteSongs)
          );
        }
    );
  }

  void removeSong(int index) {
    favoriteSongs.removeAt(index);
    emit(
        FavoriteSongsLoaded(favoriteSongs: favoriteSongs)
    );
  }

}