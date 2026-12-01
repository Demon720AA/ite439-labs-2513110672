Future<List<String>> fetchNames() async {
  await Future.delayed(const Duration(seconds: 2));
  return ['เมาส์', 'แล็ปท็อป', 'คีย์บอร์ด'];
}//end of method fetchNames()

Future<String> safeFetch({required bool shouldFail}) async {
  try{
      if (shouldFail){
        throw Exception('เครือข่ายขัดข้อง');
      }
      final items = await fetchNames();
      return 'โหลดสำเร็จ: ${items.length} รายการ';
  } catch (e) {
    return 'โหลดไม่สำเร็จ:$e'; 
  }
}

void main() async {
  print('เริ่มโหลด...');
  final names = await fetchNames(); 
  print(names);
  print('โหลดเสร็จ');

  print(await safeFetch(shouldFail: true));
  print(await safeFetch(shouldFail: false));
}//end of main