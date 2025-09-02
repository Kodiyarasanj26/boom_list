import 'package:equatable/equatable.dart';
import '../model/book_model.dart';

abstract class BookEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadBooks extends BookEvent {}

class AddBook extends BookEvent {
  final Book book;

  AddBook(this.book);

  @override
  List<Object> get props => [book];
}
class RemoveBook extends BookEvent {
  final Book book;

  RemoveBook(this.book);

  @override
  List<Object> get props => [book];
}
