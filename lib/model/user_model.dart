class User {
  final String imageUrl;
  final String userId;
  final String name;

  const User({
    required this.imageUrl,
    required this.userId,
    required this.name,
  });
}

final List<User> userList = [
  User(
    imageUrl:
        "https://www.shutterstock.com/image-photo/passport-photo-man-on-white-260nw-2538513719.jpg",
    userId: "alex_01",
    name: "Alex Johnson",
  ),
  User(
    imageUrl:
        "https://www.shutterstock.com/image-photo/passport-photo-real-young-woman-260nw-2276598297.jpg",
    userId: "sophia_02",
    name: "Sophia Williams",
  ),
  User(
    imageUrl:
        "https://www.bwillcreative.com/wp-content/uploads/2023/03/how-to-make-a-passport-size-photo-in-photoshop-7.jpg",
    userId: "michael_03",
    name: "Michael Brown",
  ),
  User(
    imageUrl:
        "https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cGFzc3BvcnQlMjBwaG90b3xlbnwwfHwwfHx8MA%3D%3D&fm=jpg&q=60&w=3000",
    userId: "emily_04",
    name: "Emily Davis",
  ),
  User(imageUrl: "", userId: "noah_11", name: "Noah White"),
  User(
    imageUrl:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRax9Ky5WfHXrOEiwUyJxsqiLzFPiXNpNw-JQ&s",
    userId: "daniel_05",
    name: "Daniel Miller",
  ),
  User(
    imageUrl:
        "https://t3.ftcdn.net/jpg/06/02/18/62/360_F_602186218_fpYxVU19SUIV1IFYU6g144NBh28dWeFY.jpg",
    userId: "oliv_06",
    name: "Oliv Taylor",
  ),
  User(imageUrl: "", userId: "isabella_10", name: "Isabella Jackson"),
  User(
    imageUrl:
        "https://t4.ftcdn.net/jpg/01/24/84/83/360_F_124848388_cjx0VIF3BdR6yveB7ZguDSlEpM91tbrM.jpg",
    userId: "ethan_07",
    name: "Ethan Wilson",
  ),
  User(imageUrl: "", userId: "ava_08", name: "Ava Anderson"),
  User(
    imageUrl:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS6zm0TqqkPhNTy_qbKfbjMkQUQywUdT7u_Kg&s",
    userId: "liam_09",
    name: "Liam Thomas",
  ),
  User(imageUrl: "", userId: "mia_12", name: "Mia Harris"),
];
