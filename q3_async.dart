Future<Map<String,dynamic>> fethOrder(int orderId) async{
    await Future.delayed(Duration(seconds: 2));
    if(orderId <= 0){
        throw Exception("รหัสไม่ถูกต้อง");
    } return {
        "Id" : "7",
        "menu" : "กาแฟดำ",
        "total" : "55",
    };
}

Stream<String> trackOrder() async*{
    await Future.delayed(Duration(seconds: 1));
    yield "รับออร์เดอร์แล้ว";
    await Future.delayed(Duration(seconds: 1));
    yield "กำลังจัดทำ";
    await Future.delayed(Duration(seconds: 1));
    yield "จัดส่งเรียบร้อย";
}

void main() async{
    print("เริ่มโหลดข้อมูล....");
    try {
        Map<String, dynamic> pro = await fethOrder(1);
        print("ได้รับข้อมูล : $pro");
    } catch (e) {
        print("เกิดข้อผิดพลาด : $e");
    } finally {
        print("เสร็จสิ้น");
    }

    try {
        Map<String, dynamic> pro = await fethOrder(0);
        print("ได้รับข้อมูล : $pro");
    } catch (e) {
        print("เกิดข้อผิดพลาด : $e");
    } finally {
        print("เสร็จสิ้น");
    }

    await for(String status in trackOrder()){
        print("สถาณะ : $status");
    }

    print("ติดตามสถานะเสร็จสิ้น");
}