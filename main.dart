import 'dart:io';

void main(){

  List<List<bool>> seats =
      List.generate(5, (int index) => List.filled(5, false));

  Map<List<int>, Map<String, String>> bookings = {};

  bool flag = true;

  print("Welcome To Our Theater");

  while(flag){

    displayOptions();
    int choice = userInput();

    switch(choice){

      case 1:
        newBook(seats, bookings);
        break;

      case 2:
        displaySeats(seats);
        break;

      case 3:
        displayBookings(bookings);
        break;

      case 4:
        flag = false;
        print("See You Back");
        break;

      default:
        print("Invalid choice");
    }
  }
}

void displayOptions(){
  print("\npress 1 to book new seat");
  print("press 2 to show the theater seats");
  print("press 3 to show users data");
  print("press 4 to exit");
  stdout.write("input=> ");
}

int userInput(){
  return int.parse(stdin.readLineSync()!);
}

void displaySeats(List<List<bool>> seats){

  print("\nTheater Seats:");

  for(int i = 0; i < seats.length; i++){
    for(int j = 0; j < seats[i].length; j++){

      if(seats[i][j] == true){
        stdout.write("B ");
      }else{
        stdout.write("E ");
      }

    }
    print("");
  }
}

void newBook(List<List<bool>> seats,
    Map<List<int>, Map<String, String>> bookings){

  stdout.write("Enter row (1-5): ");
  int row = int.parse(stdin.readLineSync()!) - 1;

  stdout.write("Enter column (1-5): ");
  int col = int.parse(stdin.readLineSync()!) - 1;

  if(row < 0 || row >= 5 || col < 0 || col >= 5){
    print("Invalid seat position!");
    return;
  }

  if(seats[row][col] == true){
    print("Seat already booked!");
    return;
  }

  stdout.write("Enter your name: ");
  String name = stdin.readLineSync()!;

  stdout.write("Enter your phone number: ");
  String phone = stdin.readLineSync()!;

  seats[row][col] = true;

  bookings[[row, col]] = {
    "name": name,
    "phone": phone
  };

  print("Seat booked successfully!");
}

void displayBookings(
    Map<List<int>, Map<String, String>> bookings){

  if(bookings.isEmpty){
    print("No bookings yet.");
    return;
  }

  print("\nUsers Booking Details:");

  bookings.forEach((key, value){

    int row = key[0] + 1;
    int col = key[1] + 1;

    print("Seat $row,$col: ${value["name"]} - ${value["phone"]}");

  });
}