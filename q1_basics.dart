const double vateRate = 0.07;

double calcTotal({required int price, required int qty, double discount = 0}){
    return(price * qty - discount) * (1 + vateRate);
}

void main(){
    final String shopName = "Dart Cafe";
    print("ร้าน : $shopName");
    print("อัตราภาษี : $vateRate");

    List<String> categories = ['เครื่องดื่ม' , 'ของหวาน' ,'น้ำเปล่า'];
    print("หมวดหมู่เมณู : $categories");

    Map<String, int > menu = {
        "ชาไทย" : 40,
        "กาแฟดำ" : 55,
        "เค้กส้ม" : 45,
        "น้ำเปล่า" : 15,
    };
    print("เมนูทั้งหมด : ${menu.length} รายการ");
    print("ชาไทย : ${menu['ชาไทย']} บาท");


    print("เมนูตั้งแต่ 50 บาทขึ้นไป");

    for (MapEntry<String, int> entry in menu.entries) {
        if(entry.value >= 50){
           print("${entry.key} : ${entry.value} บาท");
        }
    }
    print("-------");
    
    double totalnoDiscount = calcTotal(price: 55, qty: 2);
    double totalDiscount = calcTotal(price: 55, qty: 2, discount: 10);

    print("ยอดเงินสุทธิไม่รวมส่วนลด : $totalnoDiscount");
    print("ยอดเงินสุทธิรวมส่วนลด : $totalDiscount");
    print("------");

    String ? coupon;
    print("ความยาวคูปอง : ${coupon?.length ?? 0}");
    coupon ??= "No COUPON";
    print("คูปองหลังกำหนดค่า : $coupon");
}

