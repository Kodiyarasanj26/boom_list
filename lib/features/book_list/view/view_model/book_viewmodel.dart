import 'package:book_list/features/book_list/bloc/book_list_bloc.dart';
import '../../bloc/book_list_event.dart';
import '../../model/book_model.dart';


class BookViewModel {
  final BookListBloc bookBloc;

  BookViewModel(this.bookBloc);

  void loadBooks() {
    bookBloc.add(LoadBooks());
  }

  void addBook(Book book) {
    bookBloc.add(AddBook(book));
  }
}
