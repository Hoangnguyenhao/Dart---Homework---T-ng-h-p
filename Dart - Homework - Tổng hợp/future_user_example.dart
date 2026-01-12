Future<Map<String, dynamic>> fetchUserById(int id) {
  return Future.delayed(const Duration(milliseconds: 500), () {
    if (id == 101) {
      return {
        'id': 101,
        'name': 'User101',
        'age': 20,
      };
    }
    throw Exception('User with id $id not found');
  });
}

void main() {
  List<int> userIds = [101, 102, 103];

  for (int id in userIds) {
    fetchUserById(id)
        .then((user) {
          print(
            'User ID: ${user['id']}, '
            'Name: ${user['name']}, '
            'Age: ${user['age']}',
          );
        })
        .catchError((error) {
          print('Failed to load user $id: $error');
        });
  }
}
