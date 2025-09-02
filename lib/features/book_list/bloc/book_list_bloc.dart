import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../model/book_model.dart';
import 'book_list_event.dart';

part 'book_list_state.dart';

class BookListBloc extends Bloc<BookEvent, BookListState> {
  BookListBloc() : super(BookListInitial()) {
    on<LoadBooks>(_onLoadBooks);
    on<AddBook>(_onAddBook);
    on<RemoveBook>(_onRemoveBook);
  }

  Future<void> _onLoadBooks(LoadBooks event, Emitter<BookListState> emit) async {
    emit(BookLoading());
    await Future.delayed(const Duration(seconds: 1));

    final books = [
      Book(
        title: "Atomic Habits",
        author: "James Clear",
        imageUrl: "https://m.media-amazon.com/images/I/81Yb1R0K2+L.jpg",
      ),
      Book(
        title: "The Alchemist",
        author: "Paulo Coelho",
        imageUrl: "https://m.media-amazon.com/images/I/71aFt4+OTOL.jpg",
      ),
      Book(
        title: "Rich Dad Poor Dad",
        author: "Robert Kiyosaki",
        imageUrl: "https://m.media-amazon.com/images/I/81bsw6fnUiL.jpg",
      ),
      Book(
        title: "Think and Grow Rich",
        author: "Napoleon Hill",
        imageUrl: "https://m.media-amazon.com/images/I/71UypkUjStL.jpg",
      ),
      Book(
        title: "The 7 Habits of Highly Effective People",
        author: "Stephen R. Covey",
        imageUrl: "https://m.media-amazon.com/images/I/81cpDaCJJCL.jpg",
      ),
      Book(
        title: "Deep Work",
        author: "Cal Newport",
        imageUrl: "https://m.media-amazon.com/images/I/71g2ednj0JL.jpg",
      ),
      Book(
        title: "Start With Why",
        author: "Simon Sinek",
        imageUrl: "https://m.media-amazon.com/images/I/71EVkA1L7uL.jpg",
      ),
      Book(
        title: "The Psychology of Money",
        author: "Morgan Housel",
        imageUrl: "https://m.media-amazon.com/images/I/81Lb75rUhLL.jpg",
      ),
      Book(
        title: "Ikigai: The Japanese Secret to a Long and Happy Life",
        author: "Héctor García & Francesc Miralles",
        imageUrl: "https://m.media-amazon.com/images/I/81l3rZK4lnL.jpg",
      ),
    ];



    emit(BookLoaded(books));
  }

  void _onAddBook(AddBook event, Emitter<BookListState> emit) {
    if (state is BookLoaded) {
      final currentState = state as BookLoaded;
      final updatedList = List<Book>.from(currentState.books)..add(event.book);
      emit(BookLoaded(updatedList));
    }
  }

  void _onRemoveBook(RemoveBook event, Emitter<BookListState> emit) {
    if (state is BookLoaded) {
      final currentState = state as BookLoaded;
      final updatedList = List<Book>.from(currentState.books)..remove(event.book);
      emit(BookLoaded(updatedList));
    }
  }
}
