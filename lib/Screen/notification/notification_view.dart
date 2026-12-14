import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app_route/app_pages.dart';
import '../../constants/rs_c.dart';
import '../../widget/styles/rs_style.dart';
import 'notification_controller.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return NotificationsViewState();
  }
}

class NotificationsViewState extends GetView<NotificationController> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: RSColor.white.withOpacity(.95),
        appBar: AppBar(
            backgroundColor:RSColor.cbtNewPrimary.withOpacity(0.4),
            automaticallyImplyLeading: false,
            title: Text("Notifications",
                style: TStyle.f20_R.styleWith(
                    color: const Color(0xff01100d), fontWeight: FontWeight.w900)),
            centerTitle: true,
            actions: [
              Padding(
                  padding: const EdgeInsets.only(right: 22),
                  child: IconButton(
                      style:
                      IconButton.styleFrom(backgroundColor: Colors.white),
                      icon: const Icon(Icons.close,
                          color: Color(0xff01100d), size: 30),
                      onPressed: () => Get.back()))
            ]),
        body:Obx(() {
          if (controller.notifications.isEmpty) {
            return  Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                          height: Get.height * 0.63,
                          child:  Image(
                            image: AssetImage("assets/Icons/notifications.png"),width: 200,)),
                      Text("NO NOTIFICATIONS",
                          style: TStyle.f24_R.styleWith(
                              color: const Color(0xff01090e),
                              fontWeight: FontWeight.w900)),
                      const SizedBox(height: 5),
                      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        const SizedBox(width: 10),
                        Container(height: 2, width: 110, color: const Color(0xff787878))
                      ]),
                      const SizedBox(height: 5),
                      Text("We will notify you when there's \nsomething new",
                          style: TStyle.f14_R.styleWith(
                              color: const Color(0xff787878),
                              fontWeight: FontWeight.w500))
                    ]));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(14),
            itemCount: controller.notifications.length,
            itemBuilder: (context, index) {
              final item = controller.notifications[index];

              return Dismissible(
                key: Key(item.toString()),
                direction: DismissDirection.endToStart,

                background: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  alignment: Alignment.centerRight,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.delete, color: Colors.white, size: 28),
                ),

                onDismissed: (direction) {
                  controller.notifications.removeAt(index);
                  controller.saveNotifications();
                },

                child: InkWell(
                  onTap: () {
                    controller.markAsRead(index);
                    Get.toNamed(Routes.HOME_MOBILE,arguments: item['url']);
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: item['isRead'] == false
                          ? Colors.white
                          : const Color(0xffE8F4F5),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: item['image'] != null
                              ? Image.network(
                            item['image'],
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          )
                              : Container(
                            width: 70,
                            height: 70,
                            color: const Color(0xffE8F4F5),
                            child: const Icon(Icons.notifications,
                                color: Color(0xff10808C), size: 28),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      item['title'] ?? "",
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xff0F141E),
                                      ),
                                    ),
                                  ),

                                  GestureDetector(
                                    onTap: () {
                                      controller.notifications.removeAt(index);
                                      controller.saveNotifications();
                                    },
                                    child: const Icon(Icons.delete_outline,
                                        color: Colors.red, size: 22),
                                  )
                                ],
                              ),

                              const SizedBox(height: 6),

                              Text(
                                item['body'] ?? "",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xff6B7280),
                                ),
                              ),

                              const SizedBox(height: 8),

                              Row(
                                children: [
                                  const Icon(Icons.access_time,
                                      size: 14, color: Colors.grey),
                                  const SizedBox(width: 4),
                                  Text(
                                    item['timestamp'] != null
                                        ? getTimeAgo(item['timestamp'])
                                        : "",
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const Spacer(),

                                  if (item['type'] != null)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: const Color(0xff10808C)
                                            .withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        item['type'].toString().toUpperCase(),
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xff10808C),
                                        ),
                                      ),
                                    )
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        })
    );
  }
  String getTimeAgo(String time) {
    final dateTime = DateTime.parse(time);
    final diff = DateTime.now().difference(dateTime);

    if (diff.inSeconds < 60) {
      return "Just now";
    } else if (diff.inMinutes < 60) {
      return "${diff.inMinutes} min ago";
    } else if (diff.inHours < 24) {
      return "${diff.inHours} hr ago";
    } else if (diff.inDays == 1) {
      return "Yesterday";
    } else {
      return "${diff.inDays} days ago";
    }
  }

}

