class AtbashCipher {
  String encode(String password){
    Map <String, String> encoder_abc ={
      'a': 'z',
      'b': 'y',
      'c': 'x',
      'd': 'w',
      'e': 'v',
      'f': 'u',
      'g': 't',
      'h': 's',
      'i': 'r',
      'j': 'q',
      'k': 'p',
      'l': 'o',
      'm': 'n',
      'n': 'm',
      'o': 'l',
      'p': 'k',
      'q': 'j',
      'r': 'i',
      's': 'h',
      't': 'g',
      'u': 'f',
      'v': 'e',
      'w': 'd',
      'x': 'c',
      'y': 'b',
      'z': 'a',
    };
    String result ='';
    int count = 0;
    for (String letter in password.toLowerCase().split('')){
      if (!RegExp(r'[a-z0-9]').hasMatch(letter)) continue;

      String encoded = encoder_abc[letter] ?? letter;
  
      if (count == 5) {
        result += ' ';
        count = 0;
      }
  
      result += encoded;
      count++;
    }
    return result ;
  }
  String decode(String password){
    Map <String, String> encoder_abc ={
      'a': 'z',
      'b': 'y',
      'c': 'x',
      'd': 'w',
      'e': 'v',
      'f': 'u',
      'g': 't',
      'h': 's',
      'i': 'r',
      'j': 'q',
      'k': 'p',
      'l': 'o',
      'm': 'n',
      'n': 'm',
      'o': 'l',
      'p': 'k',
      'q': 'j',
      'r': 'i',
      's': 'h',
      't': 'g',
      'u': 'f',
      'v': 'e',
      'w': 'd',
      'x': 'c',
      'y': 'b',
      'z': 'a',
    };
    String result ='';
    for (String letter in password.toLowerCase().split('')){
      if(letter  == ' '){
        continue;
      } else {
        result += encoder_abc[letter] ?? letter;
      }
      
    }
    return result;
  }
}