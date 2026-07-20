enum orderStatus{
    paid,
    pending,
    cancelled
}

abstract class MenuItem{
    static int itemcount = 0;
    final String name;
    final double baseprice;

    MenuItem(this.name, this.baseprice) {
       itemcount ++;
    }
    double price();

    void show() {
        print("$name - ${price()} บาท");
    }
}

class Drink extends MenuItem{
    final int topping;


    Drink(String name, double baseprice , this.topping) : super(name, baseprice);
    
    @override
    double price(){
    return baseprice * (10 * topping);
    }
  }
class Food extends MenuItem{
    final String size;

    Food(String name, double baseprice, this.size) : super(name, baseprice);

    @override 
    double price() { 
    double multiplier; 
    switch (size) { 
      case 'S': 
        multiplier = 1.0; 
        break; 
      case 'M': 
        multiplier = 1.2; 
        break; 
      case 'L': 
        multiplier = 1.5; 
        break; 
      default: 
        multiplier = 1.0; 
    } 
    return baseprice * multiplier; 
  }
}

class Wallet{
    double _balance = 0;
    double get balance => _balance;

    set balance(double value){
        if(value < 0) {
            print("ไม่สามารถติดลบได้");
        } else {
            _balance = value;
        }
    }
    
     bool pay(double amount) { 
    if (_balance >= amount) { 
      _balance -= amount; 
      return true; 
    } else { 
      print("ยอดเงินไม่พอ"); 
      return false; 
    } 
  } 
} 
 
String getStatusThai(orderStatus status) { 
  switch (status) { 
    case orderStatus.pending: 
      return "รอชำาระเงิน"; 
    case orderStatus.paid: 
      return "ชำาระเงินแล้ว"; 
    case orderStatus.cancelled: 
      return "ยกเลิกคำสั่งซื้อ"; 
  } 
} 
 
void main() {  
  List<MenuItem> order = [ 
    Drink("ลาเต้", 55, 1), 
    Food("ข้าวผัด", 60, "L"), 
    Drink("อเมริกาโน่", 45, 0), 
  ]; 
 
  for (MenuItem item in order) { 
    item.show(); 
  }

double total = 0.0; 
  for (MenuItem item in order) { 
    total += item.price(); 
  } 
  print("ยอดรวมทั้งสิ้น: $total บาท"); 
  print("---"); 
 
 
  Wallet wallet = Wallet(); 
   

  wallet.balance = 300.0; 
   
  wallet.balance = -50.0; 
 
  orderStatus status = orderStatus.pending; 

  if (wallet.pay(total)) { 
    print("ชำระเงินสำเร็จ"); 
    status = orderStatus.paid; 
  } 
  print("สถานะ: ${getStatusThai(status)}"); 
  print("ยอดคงเหลือ: ${wallet.balance} บาท"); 
 

  if (wallet.pay(500.0)) { 
    print("ชำระเงินส ำเร็จ"); 
    status = orderStatus.paid; 
  } else { 
    status = orderStatus.pending; 
  } 
  print("สถานะ: ${getStatusThai(status)}"); 
  print("ยอดคงเหลือ: ${wallet.balance} บาท"); 
  print("---"); 
 
  // 2.5 Static count 
  print("จำนวนรายการเมนูที ่ถูกสร้าง: ${MenuItem.itemcount}");
}