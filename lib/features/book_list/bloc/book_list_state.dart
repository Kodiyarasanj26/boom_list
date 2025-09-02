part of 'book_list_bloc.dart';

sealed class BookListState extends Equatable {
  const BookListState();
}

final class BookListInitial extends BookListState {
  @override
  List<Object> get props => [];
}


class BookLoading extends BookListState {
  @override
  List<Object?> get props => [];
}

class BookLoaded extends BookListState {
  final List<Book> books;

  const BookLoaded(this.books);

  @override
  List<Object> get props => [books];
}

class BookError extends BookListState {
  final String message;

  const BookError(this.message);

  @override
  List<Object> get props => [message];
}
