import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
// ...existing code...
import 'welcome_page.dart'; // <-- Add this import at the top
// ...existing code...
import 'lesson_detail_page.dart';
import 'help_page.dart';
import 'feedback_page.dart';
import 'about_page.dart';

class LiteracyMenuPage extends StatefulWidget {
  final String selectedLanguage;
  const LiteracyMenuPage({super.key, required this.selectedLanguage});

  @override
  _LiteracyMenuPageState createState() => _LiteracyMenuPageState();
}

class _LiteracyMenuPageState extends State<LiteracyMenuPage> {
  late String _selectedLanguage;
  final FlutterTts flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _selectedLanguage = widget.selectedLanguage;
  }

  final List<Map<String, Map<String, String>>> _lessons = [
    {
      'title': {
        'English': 'How to Send Photos in WhatsApp',
        'Hindi': 'व्हाट्सऐप में फोटो कैसे भेजें',
        'Telugu': 'వాట్సాప్‌లో ఫోటోలు ఎలా పంపాలి',
      },
      'content': {
        'English':
            '1) Open WhatsApp (green icon) on your phone.\n2) Tap the Chats section.\n3) Choose the person to send a photo to.\n4) Tap the Attach icon (paperclip).\n5) Select Gallery or Photos.\n6) Choose the photo to send.\n7) Tap Send button (paper plane symbol).',
        'Hindi':
            '1) अपने फोन में WhatsApp खोलें.\n2) Chats में जाएँ.\n3) फोटो भेजने के लिए व्यक्ति चुनें.\n4) Attach (पेपर क्लिप) आइकन दबाएँ.\n5) Gallery या Photos चुनें.\n6) फोटो चुनें.\n7) Send बटन दबाएँ.',
        'Telugu':
            '1) మీ ఫోన్‌లో WhatsApp తెరవండి.\n2) Chats లోకి వెళ్లండి.\n3) ఫోటో పంపాల సరసన ఎంచుకోండి.\n4) Attach ఐకాన్ నొక్కండి.\n5) Gallery లేదా Photos ఎంచుకోండి.\n6) ఫోటో ఎంచుకోండి.\n7) Send బటన్ నొక్కండి.',
      },
      'video': {'path': 'assets/videos/whatsapp.mp4'},
    },

    /* 2) Google Pay */
    {
      'title': {
        'English': 'How to Send Money in PhonePe',
        'Hindi': 'PhonePe में पैसे कैसे भेजें',
        'Telugu': 'PhonePe లో డబ్బులు ఎలా పంపాలి',
      },
      'content': {
        'English':
            '1) Open PhonePe app.\n2) Enter PhonePe PIN or unlock.\n3) Tap To Mobile Number or To Bank/UPI ID.\n4) Select person to send money to.\n5) Enter amount.\n6) Check name and amount carefully.\n7) Tap Pay.\n8) Enter UPI PIN.\n9) Wait - success message appears.',
        'Hindi':
            '1) PhonePe ऐप खोलें.\n2) PIN डालें या अनलॉक करें.\n3) To Mobile Number या To Bank/UPI ID दबाएँ.\n4) व्यक्ति चुनें.\n5) राशि दर्ज करें.\n6) नाम और राशि जाँचें.\n7) Pay बटन दबाएँ.\n8) UPI PIN डालें.\n9) इंतज़ार करें - सफल संदेश.',
        'Telugu':
            '1) PhonePe యాప్ తెరవండి.\n2) PIN నమోదు చేయండి.\n3) To Mobile Number ట్యాప్ చేయండి.\n4) ఎంపిక చేయండి.\n5) మొత్తం నమోదు చేయండి.\n6) విధిగా జాగ్రత్త చూడండి.\n7) Pay నొక్కండి.\n8) UPI PIN నమోదు చేయండి.\n9) వేచి ఉండండి - సందేశం.',
      },
      'video': {'path': 'assets/videos/phonepay.mp4'},
    },

    /* 3) YouTube */
    {
      'title': {
        'English': 'How to Search for a Video in YouTube',
        'Hindi': 'YouTube में वीडियो कैसे खोजें',
        'Telugu': 'YouTube లో వీడియో ఎలా వెతకాలి',
      },
      'content': {
        'English':
            '1) Open YouTube app.\n2) Tap Search icon (magnifying glass).\n3) Tap search box.\n4) Type video/song/scene name.\n5) Tap Search button.\n6) Video list appears.\n7) Tap video to watch.\n8) Video starts playing.',
        'Hindi':
            '1) YouTube ऐप खोलें.\n2) Search आइकन दबाएँ.\n3) सर्च बॉक्स दबाएँ.\n4) वीडियो/गाने का नाम टाइप करें.\n5) Search बटन दबाएँ.\n6) वीडियो की सूची दिखेगी.\n7) वीडियो दबाएँ.\n8) वीडियो चलना शुरू होगा.',
        'Telugu':
            '1) YouTube యాప్ తెరవండి.\n2) Search ఐకాన్ నొక్కండి.\n3) సెర్చ్ బాక్స్ నొక్కండి.\n4) వీడియో/పాట పేరు టైప్ చేయండి.\n5) Search బటన్ నొక్కండి.\n6) జాబితా కనిపిస్తుంది.\n7) వీడియో నొక్కండి.\n8) ప్లే ఆరంభమవుతుంది.',
      },
      'video': {'path': 'assets/videos/youtube.mp4'},
    },

    /* 4) Google Search */
    {
      'title': {
        'English': 'How to Use Google Search',
        'Hindi': 'Google Search का उपयोग कैसे करें',
        'Telugu': 'Google Search ఎలా ఉపయోగించాలి',
      },
      'content': {
        'English':
            '1) Open Google app or Chrome.\n2) Tap Search box.\n3) Type what you want (place, question, medicine, recipe).\n4) Tap Search button.\n5) Results appear.\n6) Tap result to open.\n7) Read information carefully.',
        'Hindi':
            '1) Google या Chrome खोलें.\n2) Search बॉक्स दबाएँ.\n3) जानकारी टाइप करें.\n4) Search बटन दबाएँ.\n5) परिणाम दिखेंगे.\n6) परिणाम खोलें.\n7) जानकारी पढ़ें.',
        'Telugu':
            '1) Google లేదా Chrome తెరవండి.\n2) Search బాక్స్ నొక్కండి.\n3) సమాచారం టైప్ చేయండి.\n4) Search బటన్ నొక్కండి.\n5) ఫలితాలు కనిపిస్తాయి.\n6) ఫలితం తెరవండి.\n7) సమాచారం చదవండి.',
      },
      'video': {'path': 'assets/videos/google.mp4'},
    },

    /* 5) Google Maps */
    {
      'title': {
        'English': 'How to Use Google Maps',
        'Hindi': 'गूगल मैप्स का उपयोग कैसे करें',
        'Telugu': 'గూగుల్ మ్యాప్స్ ఎలా ఉపయోగించాలి',
      },
      'content': {
        'English':
            '1) Open Google Maps.\n2) Allow location access.\n3) Tap Search box.\n4) Type place name or address.\n5) Select correct place.\n6) Tap Directions.\n7) Choose travel mode (car/bike/bus/walk).\n8) Tap Start.\n9) Follow route and voice directions.',
        'Hindi':
            '1) Google Maps खोलें.\n2) लोकेशन अनुमति दें.\n3) Search बॉक्स दबाएँ.\n4) जगह का नाम टाइप करें.\n5) सही स्थान चुनें.\n6) Directions दबाएँ.\n7) यात्रा तरीका चुनें.\n8) Start दबाएँ.\n9) रास्ता और निर्देशों का पालन करें.',
        'Telugu':
            '1) Google Maps తెరవండి.\n2) లోకేషన్ అనుమతి ఇవ్వండి.\n3) Search బాక్స్ నొక్కండి.\n4) స్థలం పేరు కీవచనం చేయండి.\n5) సరైన స్థానం ఎంచుకోండి.\n6) Directions నొక్కండి.\n7) ప్రయాణ విధానం ఎంచుకోండి.\n8) Start నొక్కండి.\n9) మార్గాన్ని అనుసరించండి.',
      },
      'video': {'path': 'assets/videos/maps.mp4'},
    },

    /* 6) Check Bank Balance */
    {
      'title': {
        'English': 'How to Check Bank Balance',
        'Hindi': 'बैंक बैलेंस कैसे देखें',
        'Telugu': 'బ్యాంక్ బ్యాలెన్స్ ఎలా చూడాలి',
      },
      'content': {
        'English':
            '1) Open bank app or UPI app.\n2) Enter password or unlock.\n3) Find Check Balance option.\n4) Tap it.\n5) Choose account if needed.\n6) Enter UPI PIN.\n7) Wait a few seconds.\n8) Balance appears on screen.',
        'Hindi':
            '1) बैंक ऐप खोलें.\n2) पासवर्ड डालें या अनलॉक करें.\n3) Check Balance विकल्प खोजें.\n4) दबाएँ.\n5) खाता चुनें.\n6) UPI PIN डालें.\n7) कुछ सेकंड रुकें.\n8) बैलेंस दिखेगा.',
        'Telugu':
            '1) బ్యాంక్ యాప్ తెరవండి.\n2) పాస్‌వర్డ్ నమోదు చేయండి.\n3) Check Balance కనుగొనండి.\n4) నొక్కండి.\n5) ఖాతా ఎంచుకోండి.\n6) UPI PIN నమోదు చేయండి.\n7) వేచి ఉండండి.\n8) బ్యాలెన్స్ కనిపిస్తుంది.',
      },
      'video': {'path': 'assets/videos/ppay balance.mp4'},
    },

    /* 7) PhonePe */
    {
      'title': {
        'English': 'How to Scan and Pay the QR Code',
        'Hindi': 'चौकोर चिन्ह को दिखाकर पैसे कैसे भेजें',
        'Telugu': 'చదరపు గుర్తును చూపించి డబ్బు ఎలా చెల్లించాలి',
      },
      'content': {
        'English':
            '1) Open payment app (PhonePe/Google Pay).\n2) Enter password or unlock.\n3) Tap Scan & Pay.\n4) Point camera at QR code.\n5) Wait for scan.\n6) Check shop/person name.\n7) Enter amount.\n8) Tap Pay.\n9) Enter UPI PIN.\n10) Success message appears.',
        'Hindi':
            '1) भुगतान ऐप खोलें.\n2) पासवर्ड डालें.\n3) Scan & Pay दबाएँ.\n4) कैमरा QR की ओर करें.\n5) स्कैन होने का इंतज़ार करें.\n6) दुकान का नाम देखें.\n7) रकम डालें.\n8) Pay दबाएँ.\n9) UPI PIN डालें.\n10) सफल संदेश दिखेगा.',
        'Telugu':
            '1) చెల్లింపు యాప్ తెరవండి.\n2) పాస్‌వర్డ్ నమోదు చేయండి.\n3) Scan & Pay నొక్కండి.\n4) కెమెరా QR వైపు చేయండి.\n5) స్కాన్ కోసం వేచి ఉండండి.\n6) దుకాణం చూడండి.\n7) రకం నమోదు చేయండి.\n8) Pay నొక్కండి.\n9) UPI PIN నమోదు చేయండి.\n10) సందేశం కనిపిస్తుంది.',
      },
      'video': {'path': 'assets/videos/scan&pay.mp4'},
    },

    /* 8) Google Drive */
    {
      'title': {
        'English': 'How to Use Voice Search',
        'Hindi': 'आवाज़ से खोज कैसे करें',
        'Telugu': 'మాట్లాడి వెతకడం ఎలా చేయాలి',
      },
      'content': {
        'English':
            '1) Open Google, Chrome, or YouTube.\n2) Tap Mic button.\n3) Allow microphone permission.\n4) Hold phone near mouth.\n5) Speak clearly what to search.\n6) Phone listens and types.\n7) Results appear.\n8) Tap result to open.',
        'Hindi':
            '1) Google, Chrome या YouTube खोलें.\n2) Mic बटन दबाएँ.\n3) माइक की अनुमति दें.\n4) फोन को मुँह के पास रखें.\n5) साफ़-साफ़ बोलें.\n6) फोन सुनता है.\n7) परिणाम दिखते हैं.\n8) परिणाम खोलें.',
        'Telugu':
            '1) Google, Chrome లేదా YouTube తెరవండి.\n2) Mic బటన్ నొక్కండి.\n3) మైక్ అనుమతి ఇవ్వండి.\n4) ఫోన్ వద్ద ఉంచండి.\n5) స్పష్టంగా మాట్లాడండి.\n6) ఫోన్ విని రాస్తుంది.\n7) ఫలితాలు కనిపిస్తాయి.\n8) తెరవండి.',
      },
      'video': {'path': 'assets/videos/googledrive.mp4'},
    },

    /* 9) Lock/Unlock Phone */
    {
      'title': {
        'English': 'How to Set a Phone Lock (Pattern, PIN, or Password)',
        'Hindi': 'फ़ोन में लॉक (पिन/पैटर्न) कैसे लगाएँ',
        'Telugu': 'ఫోన్‌లో లాక్ (పిన్/ప్యాటర్న్) ఎలా పెట్టాలి',
      },
      'content': {
        'English':
            '1) Open Settings.\n2) Tap Security or Lock Screen.\n3) Tap Set Screen Lock.\n4) Choose lock type (Pattern/PIN/Password).\n5) If Pattern: draw and confirm.\n6) If PIN: enter and confirm numbers.\n7) If Password: enter and confirm.\n8) Complete extra steps if shown.\n9) Lock is saved.\n10) Use lock every time to open phone.',
        'Hindi':
            '1) सेटिंग्स खोलें.\n2) Security या Lock Screen दबाएँ.\n3) Set Screen Lock दबाएँ.\n4) ताला चुनें (Pattern/PIN/Password).\n5) अगर Pattern: बनाएँ और पक्का करें.\n6) अगर PIN: डालें और पक्का करें.\n7) अगर Password: लिखें और पक्का करें.\n8) अगर और कदम हों तो करें.\n9) ताला सेव हो जाएगा.\n10) हर बार यही ताला लगाकर खोलें.',
        'Telugu':
            '1) సెట్టింగ్స్ తెరవండి.\n2) Security లేదా Lock Screen నొక్కండి.\n3) Set Screen Lock నొక్కండి.\n4) తాళం రకం ఎంచుకోండి.\n5) Pattern: గీయండి, నిర్ధారించండి.\n6) PIN: నమోదు, నిర్ధారించండి.\n7) Password: రాయండి, నిర్ధారించండి.\n8) ఉన్న అన్ని కదమలు చేయండి.\n9) తాళం సేవ్ అవుతుంది.\n10) ప్రతిసారి యాలాన్ని ఉపయోగించండి.'
      },
      'video': {'path': 'assets/videos/lock_unlock.mp4'},
    },

    /* 10) Take Screenshot */
    {
      'title': {
        'English': 'How to Take a Screenshot',
        'Hindi': 'स्क्रीनशॉट कैसे लें',
        'Telugu': 'స్క్రీన్‌షాట్ ఎలా తీయాలి',
      },
      'content': {
        'English':
            '1) Open the page you want.\n2) Press “Power” + “Volume Down” together.\n3) Screen flashes.\n4) Find it in “Photos/Screenshots”.\n5) Or use Quick Settings “Screenshot” button.',
        'Hindi':
            '1) जिस पेज की तस्वीर चाहिए, वह खोलें।\n2) “पावर” + “वॉल्यूम डाउन” साथ दबाएँ।\n3) स्क्रीन चमकेगी।\n4) “फ़ोटो/स्क्रीनशॉट” में मिल जाएगा।\n5) या क्विक सेटिंग्स में “स्क्रीनशॉट” बटन दबाएँ।',
        'Telugu':
            '1) కావలసిన పేజీ తెరవండి.\n2) “పవర్” + “వాల్యూమ్ డౌన్” కలిసి నొక్కండి.\n3) స్క్రీన్ మెరుస్తుంది.\n4) “ఫోటోలు/స్క్రీన్‌షాట్స్”లో దొరుకుతుంది.\n5) లేదా క్విక్ సెట్టింగ్స్‌లో “స్క్రీన్‌షాట్” బటన్ వాడండి.',
      },
      'video': {'path': 'assets/videos/screenshot.mp4'},
    },

    /* 11) Set Alarm */
    {
      'title': {
        'English': 'How to Set an Alarm',
        'Hindi': 'अलार्म कैसे सेट करें',
        'Telugu': 'అలారం ఎలా పెట్టాలి',
      },
      'content': {
        'English':
            '1) Open “Clock”.\n2) Tap “Alarm”.\n3) Tap “+”.\n4) Choose time.\n5) Select days (optional).\n6) Save. Phone will ring at that time.',
        'Hindi':
            '1) “घड़ी” ऐप खोलें।\n2) “अलार्म” चुनें।\n3) “+” दबाएँ।\n4) समय चुनें।\n5) दिन चुनें (इच्छानुसार)।\n6) सेव करें। समय पर फ़ोन बजेगा।',
        'Telugu':
            '1) “గడియారం” యాప్ తెరవండి.\n2) “అలారం” ఎంచుకోండి.\n3) “+” ట్యాప్ చేయండి.\n4) సమయం ఎంచుకోండి.\n5) రోజులు ఎంచుకోండి (ఐచ్చికం).\n6) సేవ్ చేయండి. ఆ సమయానికి ఫోన్ మోగుతుంది.',
      },
      'video': {'path': 'assets/videos/alarm.mp4'},
    },

    /* 12) Use Torch */
    {
      'title': {
        'English': 'How to Use Torch (Flashlight)',
        'Hindi': 'टॉर्च (फ़्लैशलाइट) का उपयोग कैसे करें',
        'Telugu': 'టార్చ్ (ఫ్లాష్‌లైట్) ఎలా వాడాలి',
      },
      'content': {
        'English':
            '1) Swipe down to open Quick Settings.\n2) Tap “Torch/Flashlight”.\n3) Tap again to turn OFF.\n4) In Camera, torch is “Flash” icon.',
        'Hindi':
            '1) ऊपर से नीचे स्वाइप कर क्विक सेटिंग्स खोलें।\n2) “टॉर्च/फ़्लैशलाइट” पर टैप करें।\n3) बंद करने के लिए फिर से टैप करें।\n4) कैमरा में “फ़्लैश” आइकन टॉर्च जैसा होता है।',
        'Telugu':
            '1) పై నుంచి కిందకు స్వైప్ చేసి క్విక్ సెట్టింగ్స్ తెరవండి.\n2) “టార్చ్/ఫ్లాష్‌లైట్” ట్యాప్ చేయండి.\n3) ఆఫ్ చేయడానికి మళ్లీ ట్యాప్ చేయండి.\n4) కెమెరాలో “ఫ్లాష్” ఐకాన్ టార్చ్‌లా పనిచేస్తుంది.',
      },
      'video': {'path': 'assets/videos/torch.mp4'},
    },

    /* 13) Use Camera */
    {
      'title': {
        'English': 'How to Use Camera',
        'Hindi': 'कैमरा कैसे इस्तेमाल करें',
        'Telugu': 'కెమెరా ఎలా వాడాలి',
      },
      'content': {
        'English':
            '1) Open “Camera”.\n2) Point to the subject.\n3) Tap big circle to take photo.\n4) Swipe to “Video” for recording.\n5) Tap switch icon to use front camera.',
        'Hindi':
            '1) “कैमरा” खोलें।\n2) जिस चीज़ की फोटो चाहिए, उसकी ओर कैमरा करें।\n3) बड़ा गोल बटन दबाकर फोटो लें।\n4) “वीडियो” पर स्वाइप करके रिकॉर्ड करें।\n5) सामने का कैमरा चाहिए तो “स्विच” आइकन दबाएँ।',
        'Telugu':
            '1) “కెమెరా” తెరవండి.\n2) ఫోటో తీయాల్సిన దాని వైపు చూపించండి.\n3) పెద్ద గుండ్రని బటన్ నొక్కి ఫోటో తీసుకోండి.\n4) “వీడియో”కి స్వైప్ చేసి రికార్డ్ చేయండి.\n5) ముందు కెమెరా కోసం “స్విచ్” ఐకాన్ ట్యాప్ చేయండి.',
      },
      'video': {'path': 'assets/videos/camera.mp4'},
    },

    /* 14) Change Phone Language */
    {
      'title': {
        'English': 'How to Change Phone Language',
        'Hindi': 'फ़ोन की भाषा कैसे बदलें',
        'Telugu': 'ఫోన్ భాషను ఎలా మార్చాలి',
      },
      'content': {
        'English':
            '1) Open “Settings”.\n2) Tap “System” or “Additional settings”.\n3) Tap “Languages & input”.\n4) Tap “Languages”.\n5) Add your language and move it to top.\n6) Phone menus will change.',
        'Hindi':
            '1) “सेटिंग्स” खोलें।\n2) “सिस्टम/अतिरिक्त सेटिंग्स” में जाएँ।\n3) “भाषाएँ व इनपुट” चुनें।\n4) “भाषाएँ” खोलें।\n5) अपनी भाषा जोड़ें और ऊपर रखें।\n6) फ़ोन के मेनू बदल जाएँगे।',
        'Telugu':
            '1) “సెట్టింగ్స్” తెరవండి.\n2) “సిస్టమ్/అదనపు సెట్టింగ్స్”కి వెళ్లండి.\n3) “భాషలు & ఇన్‌పుట్” ఎంచుకోండి.\n4) “భాషలు” తెరవండి.\n5) మీ భాషను జోడించి పైకి పెట్టండి.\n6) ఫోన్ మెనూలు మారతాయి.',
      },
      'video': {'path': 'assets/videos/change_language.mp4'},
    },

    /* 15) ShareMe (file sharing) */
    {
      'title': {
        'English': 'How to Share Files with ShareMe',
        'Hindi': 'शेयरमी से फ़ाइलें कैसे भेजें',
        'Telugu': 'షేర్‌మీ ద్వారా ఫైళ్లను ఎలా పంపాలి',
      },
      'content': {
        'English':
            'Sender:\n1) Open “ShareMe”.\n2) Tap “Send”.\n3) Select photos/videos/apps.\n4) Tap “Send”. A QR will show.\n\nReceiver:\n5) Open “ShareMe”. Tap “Receive”.\n6) Scan the QR or choose from list.\n7) Wait till transfer completes.',
        'Hindi':
            'भेजने वाला:\n1) “शेयरमी” खोलें।\n2) “भेजें” दबाएँ।\n3) फ़ोटो/वीडियो/ऐप चुनें।\n4) “भेजें” दबाएँ, क्यूआर दिखेगा।\n\nपाने वाला:\n5) “शेयरमी” खोलें, “प्राप्त करें” दबाएँ।\n6) क्यूआर स्कैन करें या सूची से चुनें।\n7) ट्रांसफ़र पूरा होने तक प्रतीक्षा करें।',
        'Telugu':
            'పంపేవారు:\n1) “షేర్‌మీ” తెరవండి.\n2) “సెండ్” ట్యాప్ చేయండి.\n3) ఫోటోలు/వీడియోలు/యాప్‌లు ఎంచుకోండి.\n4) “సెండ్” ట్యాప్ చేయండి, క్యూ ఆర్ కనిపిస్తుంది.\n\nతీసుకునేవారు:\n5) “షేర్‌మీ” తెరచి “రిసీవ్” ట్యాప్ చేయండి.\n6) క్యూ ఆర్ స్కాన్ చేయండి లేదా జాబితా నుంచి ఎంచుకోండి.\n7) బదిలీ పూర్తయ్యే వరకూ వేచి ఉండండి.',
      },
      'video': {'path': 'assets/videos/shareme.mp4'},
    },

    /* 16) Where is My Train */
    {
      'title': {
        'English': 'How to Use “Where is My Train”',
        'Hindi': '“वेयर इज़ माई ट्रेन” कैसे इस्तेमाल करें',
        'Telugu': '“వేర్ ఈజ్ మై ట్రైన్” ఎలా వాడాలి',
      },
      'content': {
        'English':
            '1) Open the app.\n2) Allow location and SMS (if asked).\n3) Type train name/number.\n4) Select your train.\n5) See live status, platform, and time.\n6) Add to favourites for quick access.',
        'Hindi':
            '1) ऐप खोलें।\n2) लोकेशन व एसएमएस की अनुमति दें (यदि पूछा जाए)।\n3) ट्रेन का नाम/नंबर लिखें।\n4) अपनी ट्रेन चुनें।\n5) लाइव स्थिति, प्लेटफ़ॉर्म व समय देखें।\n6) जल्दी देखने के लिए “पसंदीदा” में जोड़ें।',
        'Telugu':
            '1) యాప్ తెరవండి.\n2) అడిగితే లోకేషన్, ఎస్ఎంఎస్ అనుమతులు ఇవ్వండి.\n3) రైలు పేరు/నంబర్ టైప్ చేయండి.\n4) మీ రైలును ఎంచుకోండి.\n5) లైవ్ స్థితి, ప్లాట్‌ఫార్మ్, సమయం చూడండి.\n6) త్వరగా చూడటానికి “ఫేవరెట్స్”లో జోడించండి.',
      },
      'video': {'path': 'assets/videos/where_is_my_train.mp4'},
    },

    /* 17) Notifications ON/OFF */
    {
      'title': {
        'English': 'How to Turn Notifications ON/OFF',
        'Hindi': 'नोटिफ़िकेशन चालू/बंद कैसे करें',
        'Telugu': 'నోటిఫికేషన్‌లను ఎలా ఆన్/ఆఫ్ చేయాలి',
      },
      'content': {
        'English':
            '1) Open “Settings”.\n2) Tap “Apps”.\n3) Choose the app.\n4) Tap “Notifications”.\n5) Turn ON/OFF the switches.\n6) Important alerts can be kept ON.',
        'Hindi':
            '1) “सेटिंग्स” खोलें।\n2) “ऐप्स” पर जाएँ।\n3) ऐप चुनें।\n4) “नोटिफ़िकेशन” खोलें।\n5) स्विच से चालू/बंद करें।\n6) ज़रूरी सूचनाएँ चालू रखें।',
        'Telugu':
            '1) “సెట్టింగ్స్” తెరవండి.\n2) “యాప్‌లు”కి వెళ్లండి.\n3) యాప్ ఎంచుకోండి.\n4) “నోటిఫికేషన్స్” తెరవండి.\n5) స్విచ్‌తో ఆన్/ఆఫ్ చేయండి.\n6) ముఖ్యమైన అలర్ట్స్ ఆన్‌గా ఉంచండి.',
      },
      'video': {'path': 'assets/videos/notifications.mp4'},
    },

    /* 18) Download Songs/Movies (Legal) */
    {
      'title': {
        'English': 'How to Download Songs/Movies (Legally)',
        'Hindi': 'गीत/फ़िल्में कानूनी रूप से कैसे डाउनलोड करें',
        'Telugu': 'పాటలు/సినిమాలు చట్టబద్ధంగా ఎలా డౌన్‌లోడ్ చేయాలి',
      },
      'content': {
        'English':
            '1) Use legal apps (YouTube Music, JioSaavn, Netflix).\n2) Open the app and search your item.\n3) Tap “Download/Save offline”.\n4) Choose quality (if asked).\n5) Find downloads inside the same app.\n6) Do not use illegal websites.',
        'Hindi':
            '1) कानूनी ऐप का उपयोग करें (यूट्यूब म्यूज़िक, जिओसावन, नेटफ्लिक्स)।\n2) ऐप खोलें और अपना गीत/फ़िल्म खोजें।\n3) “डाउनलोड/ऑफ़लाइन सेव” दबाएँ।\n4) गुणवत्ता चुनें (यदि पूछा जाए)।\n5) डाउनलोड उसी ऐप में मिलेंगे।\n6) अवैध वेबसाइटों का उपयोग न करें।',
        'Telugu':
            '1) చట్టబద్ధమైన యాప్‌లు వాడండి (యూట్యూబ్ మ్యూజిక్, జియోసావన్, నెట్‌ఫ్లిక్స్).\n2) యాప్ తెరిచి కావాల్సినది వెతకండి.\n3) “డౌన్‌లోడ్/ఆఫ్‌లైన్ సేవ్” పై ట్యాప్ చేయండి.\n4) క్వాలిటీ అడిగితే ఎంచుకోండి.\n5) డౌన్‌లోడ్లు అదే యాప్‌లో ఉంటాయి.\n6) చట్టవిరుద్ధ వెబ్‌సైట్లు వాడకండి.',
      },
      'video': {'path': 'assets/videos/legal_downloads.mp4'},
    },

    /* 19) Connect to Wi-Fi */
    {
      'title': {
        'English': 'How to Connect to Wi-Fi',
        'Hindi': 'वाई–फाई से कैसे जुड़ें',
        'Telugu': 'వై–ఫైకు ఎలా కనెక్ట్ అవ్వాలి',
      },
      'content': {
        'English':
            '1) Swipe down and long-press “Wi-Fi”.\n2) Turn Wi-Fi ON.\n3) Choose your network name.\n4) Enter password.\n5) Tap “Connect”.\n6) “Connected” will show.',
        'Hindi':
            '1) ऊपर से नीचे स्वाइप कर “वाई–फ़ाई” को दबाकर खोलें।\n2) वाई–फ़ाई चालू करें।\n3) अपना नेटवर्क नाम चुनें।\n4) पासवर्ड लिखें।\n5) “कनेक्ट” दबाएँ।\n6) “कनेक्टेड” दिखेगा।',
        'Telugu':
            '1) పై నుండి కిందకు స్వైప్ చేసి “వై–ఫై”ను నొక్కి తెరవండి.\n2) వై–ఫై ఆన్ చేయండి.\n3) మీ నెట్‌వర్క్ పేరును ఎంచుకోండి.\n4) పాస్‌వర్డ్ ఇవ్వండి.\n5) “కనెక్ట్” ట్యాప్ చేయండి.\n6) “కనెక్టెడ్” అని కనిపిస్తుంది.',
      },
      'video': {'path': 'assets/videos/wifi.mp4'},
    },

    /* 20) Find Your Mobile Number */
    {
      'title': {
        'English': 'How to Check Your Mobile Number',
        'Hindi': 'अपना मोबाइल नंबर कैसे देखें',
        'Telugu': 'మీ మొబైల్ నంబర్ ఎలా చూడాలి',
      },
      'content': {
        'English':
            '1) Open “Settings”.\n2) Tap “About phone”.\n3) Tap “SIM status”.\n4) See “My phone number”.\n5) If not shown, open your SIM app or call a friend to read it.',
        'Hindi':
            '1) “सेटिंग्स” खोलें।\n2) “अबाउट फ़ोन” पर जाएँ।\n3) “सिम स्टेटस” खोलें।\n4) “माय फ़ोन नंबर” देखें।\n5) नहीं दिखे तो अपनी सिम का ऐप खोलें या किसी को मिस्ड कॉल देकर नम्बर पूछें।',
        'Telugu':
            '1) “సెట్టింగ్స్” తెరవండి.\n2) “అబౌట్ ఫోన్”కి వెళ్లండి.\n3) “సిమ్ స్టేటస్” తెరవండి.\n4) “మై ఫోన్ నంబర్” చూడండి.\n5) కనిపించకపోతే సిమ్ యాప్ తెరవండి లేదా మిత్రునికి మిస్డ్ కాల్ చేసి నంబర్ అడగండి.',
      },
      'video': {'path': 'assets/videos/check_number.mp4'},
    },
  ];

  void _goTo(Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital Literacy App'),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF00B4DB), Color(0xFF0083B0)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF56CCF2), Color(0xFF2F80ED)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.school, color: Colors.blue),
                  ),
                  title: Text(
                    'Digital Literacy',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    'Learn • Speak • Watch',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('Home'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.help_outline),
                title: const Text('Help'),
                onTap: () =>
                    _goTo(HelpPage(selectedLanguage: _selectedLanguage)),
              ),
              ListTile(
                leading: const Icon(Icons.feedback_outlined),
                title: const Text('Feedback'),
                onTap: () => _goTo(const FeedbackPage()),
              ),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('About'),
                onTap: () => _goTo(const AboutPage()),
              ),
              const Spacer(),
              const Divider(height: 0),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const WelcomePage()),
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF8FFAE), Color(0xFF43C6AC)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 6,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.language, color: Colors.teal),
                      const SizedBox(width: 12),
                      const Text(
                        'Language:',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(width: 12),
                      DropdownButton<String>(
                        value: _selectedLanguage,
                        items: ['English', 'Hindi', 'Telugu']
                            .map(
                              (lang) => DropdownMenuItem(
                                value: lang,
                                child: Text(lang),
                              ),
                            )
                            .toList(),
                        onChanged: (value) => setState(() {
                          _selectedLanguage = value!;
                        }),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: _lessons.length,
                itemBuilder: (context, index) {
                  final lesson = _lessons[index];
                  return Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LessonDetailPage(
                            lesson: lesson,
                            selectedLanguage: _selectedLanguage,
                            flutterTts: flutterTts,
                          ),
                        ),
                      ),
                      child: ListTile(
                        leading: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [Color(0xFF11998E), Color(0xFF38EF7D)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          padding: const EdgeInsets.all(10),
                          child: const Icon(
                            Icons.smartphone,
                            color: Colors.white,
                          ),
                        ),
                        title: Text(
                          lesson['title']![_selectedLanguage]!,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
