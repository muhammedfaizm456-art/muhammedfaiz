class Solution {
  List<String> findRestaurant(List<String> list1, List<String> list2) {
    int? minIndex; 
    List<String>result = [];
    for(int i=0;i<list1.length;i++){
        if(list2.contains(list1[i])){
           int index = i+list2.indexOf(list1[i]);
            if(minIndex==null){
            minIndex = index;
            result.add(list1[i]);
           }else if(index<minIndex){
            result.clear();
            result.add(list1[i]);
           } else if(index == minIndex){
            result.add(list1[i]);
           }
           }
        }
    return result;
  }
}