package kl.ime.oh;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class Zh {
    public static int cjo = 0;
    public static boolean fw = false;
    public static boolean fws = false;
    public static boolean gl = false;
    static final String[] hn = {"〇", "一", "二", "三", "四", "五", "六", "七", "八", "九", "十"};
    public static int hz = 0;
    public static boolean jl = true;
    public static boolean mh;
    public static boolean mhHuF;
    public static boolean mhNL;
    public static boolean mhNgN;
    public static boolean sy;
    public static boolean ty;

    public static String Y(char c) {
        if (c != 'c') {
            if (c == 'v') {
                return M.lc.l(X.zh_YY) ? "eu" : "eo";
            }
            if (c == 'x') {
                return "gw";
            }
            if (c != 'z') {
                if (c == 'q') {
                    return "kw";
                }
                if (c == 'r') {
                    return "ng";
                }
            } else {
                if (M.lc.l(X.zh_YG)) {
                    return "dz";
                }
                if (M.lc.l(X.zh_YY)) {
                    return "j";
                }
            }
        } else {
            if (M.lc.l(X.zh_YG)) {
                return "ts";
            }
            if (M.lc.l(X.zh_YY)) {
                return "ch";
            }
        }
        return null;
    }

    public static void a5t(ArrayList<CharSequence> arrayList, String str) {
        String strReplace = str.toLowerCase().replace('v', (char) 252);
        String str2 = strReplace;
        for (int i = 1; i <= 5 && str2 != null; i++) {
            arrayList.add(str2);
            str2 = strReplace + i;
        }
    }

    public static boolean is(char c) {
        if (c == 14799 || c == 14800 || c == 15182 || c == 15183 || c == 18818 || c == 18819 || c == 18821 || c == 18822 || c == 18870 || c == 18871 || c == 20004 || c == 20005 || c == 20029 || c == 20030) {
            return true;
        }
        switch (c) {
            case '\t':
            case 13726:
            case 13838:
            case 14616:
            case 14815:
            case 15584:
            case 16470:
            case 16735:
            case 17207:
            case 17324:
            case 17373:
            case 17622:
            case 17996:
            case 18211:
            case 18217:
            case 18317:
            case 18810:
            case 18813:
            case 19731:
            case 19732:
            case 19733:
            case 19734:
            case 19735:
            case 19736:
            case 19737:
            case 19886:
            case 19975:
            case 19982:
            case 19987:
            case 20002:
            case 20007:
            case 20010:
            case 20012:
            case 20016:
            case 20020:
            case 20026:
            case 20041:
            case 20044:
            case 20048:
            case 20052:
            case 20064:
            case 20065:
            case 20070:
            case 20080:
            case 20081:
            case 20105:
            case 20111:
            case 20120:
            case 20122:
            case 20135:
            case 20137:
            case 20146:
            case 20149:
            case 20159:
            case 20165:
            case 20174:
            case 20177:
            case 20179:
            case 20202:
            case 20204:
            case 20215:
            case 20247:
            case 20248:
            case 20250:
            case 20251:
            case 20254:
            case 20255:
            case 20256:
            case 20260:
            case 20261:
            case 20262:
            case 20263:
            case 20266:
            case 20267:
            case 20307:
            case 20325:
            case 20384:
            case 20387:
            case 20389:
            case 20390:
            case 20391:
            case 20392:
            case 20393:
            case 20394:
            case 20396:
            case 20451:
            case 20454:
            case 20456:
            case 20457:
            case 20458:
            case 20461:
            case 20538:
            case 20542:
            case 20588:
            case 20603:
            case 20606:
            case 20607:
            case 20645:
            case 20647:
            case 20648:
            case 20649:
            case 20799:
            case 20822:
            case 20826:
            case 20848:
            case 20851:
            case 20852:
            case 20857:
            case 20859:
            case 20861:
            case 20865:
            case 20869:
            case 20872:
            case 20876:
            case 20889:
            case 20891:
            case 20892:
            case 20898:
            case 20911:
            case 20915:
            case 20917:
            case 20923:
            case 20928:
            case 20964:
            case 20971:
            case 20973:
            case 20975:
            case 20987:
            case 20988:
            case 20991:
            case 21016:
            case 21017:
            case 21018:
            case 21019:
            case 21024:
            case 21035:
            case 21036:
            case 21037:
            case 21053:
            case 21055:
            case 21056:
            case 21058:
            case 21072:
            case 21073:
            case 21093:
            case 21095:
            case 21149:
            case 21150:
            case 21153:
            case 21154:
            case 21160:
            case 21169:
            case 21170:
            case 21171:
            case 21183:
            case 21195:
            case 21210:
            case 21248:
            case 21286:
            case 21294:
            case 21306:
            case 21307:
            case 21326:
            case 21327:
            case 21333:
            case 21334:
            case 21346:
            case 21348:
            case 21351:
            case 21355:
            case 21364:
            case 21370:
            case 21378:
            case 21381:
            case 21382:
            case 21385:
            case 21387:
            case 21388:
            case 21389:
            case 21397:
            case 21410:
            case 21411:
            case 21414:
            case 21416:
            case 21417:
            case 21422:
            case 21439:
            case 21441:
            case 21442:
            case 21446:
            case 21447:
            case 21452:
            case 21457:
            case 21464:
            case 21465:
            case 21472:
            case 21494:
            case 21495:
            case 21497:
            case 21501:
            case 21525:
            case 21527:
            case 21539:
            case 21544:
            case 21548:
            case 21551:
            case 21556:
            case 21586:
            case 21587:
            case 21589:
            case 21590:
            case 21591:
            case 21592:
            case 21593:
            case 21595:
            case 21596:
            case 21647:
            case 21652:
            case 21657:
            case 21659:
            case 21661:
            case 21668:
            case 21684:
            case 21709:
            case 21713:
            case 21714:
            case 21715:
            case 21716:
            case 21717:
            case 21719:
            case 21721:
            case 21724:
            case 21725:
            case 21727:
            case 21787:
            case 21789:
            case 21792:
            case 21793:
            case 21794:
            case 21795:
            case 21796:
            case 21863:
            case 21868:
            case 21869:
            case 21870:
            case 21872:
            case 21880:
            case 21943:
            case 21949:
            case 21950:
            case 21995:
            case 21996:
            case 22003:
            case 22040:
            case 22052:
            case 22065:
            case 22108:
            case 22179:
            case 22242:
            case 22253:
            case 22257:
            case 22260:
            case 22261:
            case 22269:
            case 22270:
            case 22278:
            case 22307:
            case 22329:
            case 22330:
            case 22351:
            case 22359:
            case 22362:
            case 22363:
            case 22364:
            case 22365:
            case 22366:
            case 22367:
            case 22368:
            case 22404:
            case 22405:
            case 22406:
            case 22418:
            case 22438:
            case 22439:
            case 22441:
            case 22443:
            case 22445:
            case 22450:
            case 22452:
            case 22488:
            case 22489:
            case 22490:
            case 22511:
            case 22545:
            case 22549:
            case 22681:
            case 22766:
            case 22768:
            case 22771:
            case 22774:
            case 22788:
            case 22791:
            case 22797:
            case 22815:
            case 22836:
            case 22840:
            case 22841:
            case 22842:
            case 22849:
            case 22850:
            case 22859:
            case 22870:
            case 22885:
            case 22918:
            case 22919:
            case 22920:
            case 22953:
            case 22954:
            case 22955:
            case 22999:
            case 23044:
            case 23045:
            case 23046:
            case 23047:
            case 23048:
            case 23089:
            case 23090:
            case 23092:
            case 23155:
            case 23156:
            case 23157:
            case 23158:
            case 23210:
            case 23250:
            case 23252:
            case 23281:
            case 23351:
            case 23385:
            case 23398:
            case 23402:
            case 23425:
            case 23453:
            case 23454:
            case 23456:
            case 23457:
            case 23466:
            case 23467:
            case 23485:
            case 23486:
            case 23517:
            case 23545:
            case 23547:
            case 23548:
            case 23551:
            case 23558:
            case 23572:
            case 23576:
            case 23581:
            case 23591:
            case 23604:
            case 23608:
            case 23613:
            case 23618:
            case 23625:
            case 23626:
            case 23646:
            case 23649:
            case 23654:
            case 23679:
            case 23681:
            case 23682:
            case 23702:
            case 23703:
            case 23704:
            case 23705:
            case 23706:
            case 23707:
            case 23725:
            case 23741:
            case 23743:
            case 23747:
            case 23748:
            case 23777:
            case 23779:
            case 23780:
            case 23781:
            case 23782:
            case 23810:
            case 23811:
            case 23853:
            case 23896:
            case 23898:
            case 23899:
            case 23901:
            case 24005:
            case 24041:
            case 24047:
            case 24065:
            case 24069:
            case 24072:
            case 24079:
            case 24080:
            case 24088:
            case 24092:
            case 24102:
            case 24103:
            case 24110:
            case 24113:
            case 24123:
            case 24124:
            case 24130:
            case 24158:
            case 24182:
            case 24191:
            case 24198:
            case 24208:
            case 24209:
            case 24211:
            case 24212:
            case 24217:
            case 24222:
            case 24223:
            case 24252:
            case 24298:
            case 24320:
            case 24322:
            case 24323:
            case 24352:
            case 24357:
            case 24362:
            case 24367:
            case 24377:
            case 24378:
            case 24402:
            case 24403:
            case 24405:
            case 24422:
            case 24443:
            case 24452:
            case 24469:
            case 24518:
            case 24527:
            case 24551:
            case 24574:
            case 24576:
            case 24577:
            case 24578:
            case 24579:
            case 24580:
            case 24581:
            case 24582:
            case 24604:
            case 24635:
            case 24636:
            case 24639:
            case 24651:
            case 24691:
            case 24694:
            case 24696:
            case 24697:
            case 24698:
            case 24699:
            case 24700:
            case 24701:
            case 24742:
            case 24747:
            case 24748:
            case 24749:
            case 24751:
            case 24778:
            case 24807:
            case 24808:
            case 24809:
            case 24811:
            case 24812:
            case 24813:
            case 24814:
            case 24815:
            case 24845:
            case 24864:
            case 24868:
            case 24870:
            case 24895:
            case 24913:
            case 25015:
            case 25041:
            case 25042:
            case 25044:
            case 25094:
            case 25099:
            case 25103:
            case 25111:
            case 25112:
            case 25132:
            case 25143:
            case 25190:
            case 25191:
            case 25193:
            case 25194:
            case X.kb /* 25195 */:
            case X.lb /* 25196 */:
            case 25200:
            case 25242:
            case 25243:
            case 25247:
            case 25248:
            case 25249:
            case 25250:
            case 25252:
            case 25253:
            case 25311:
            case 25314:
            case 25315:
            case 25317:
            case 25318:
            case 25319:
            case 25320:
            case 25321:
            case 25370:
            case 25371:
            case 25372:
            case 25373:
            case 25374:
            case 25375:
            case 25376:
            case 25377:
            case 25378:
            case 25379:
            case 25380:
            case 25381:
            case 25382:
            case 25438:
            case 25439:
            case X.ac /* 25441 */:
            case 25442:
            case 25443:
            case 25454:
            case 25467:
            case 25523:
            case 25524:
            case 25527:
            case 25528:
            case 25530:
            case 25532:
            case 25597:
            case 25599:
            case 25600:
            case 25601:
            case 25602:
            case 25605:
            case 25658:
            case 25668:
            case 25669:
            case 25670:
            case 25671:
            case 25672:
            case 25674:
            case 25732:
            case 25745:
            case 25781:
            case 25783:
            case 25784:
            case 25786:
            case 25822:
            case 25874:
            case 25932:
            case 25947:
            case 25968:
            case 25995:
            case 26003:
            case 26025:
            case 26029:
            case 26080:
            case 26087:
            case 26102:
            case 26103:
            case 26104:
            case 26137:
            case 26172:
            case 26173:
            case 26174:
            case 26187:
            case 26195:
            case 26196:
            case 26197:
            case 26198:
            case 26242:
            case 26279:
            case 26415:
            case 26426:
            case 26432:
            case 26434:
            case 26435:
            case 26465:
            case 26469:
            case 26472:
            case X.ig /* 26473 */:
            case 26497:
            case 26500:
            case 26526:
            case 26530:
            case 26531:
            case 26533:
            case 26535:
            case 26536:
            case 26538:
            case 26539:
            case 26541:
            case 26588:
            case 26592:
            case 26621:
            case 26624:
            case 26629:
            case 26631:
            case 26632:
            case 26633:
            case 26634:
            case 26635:
            case 26636:
            case 26638:
            case 26639:
            case 26641:
            case 26646:
            case 26679:
            case 26686:
            case 26698:
            case 26720:
            case 26721:
            case X.bh /* 26722 */:
            case X.ch /* 26723 */:
            case 26724:
            case 26725:
            case 26726:
            case 26727:
            case 26728:
            case 26729:
            case 26790:
            case 26816:
            case 26818:
            case 26881:
            case 26911:
            case 26912:
            case 26916:
            case 26925:
            case 27004:
            case 27012:
            case 27015:
            case 27016:
            case 27017:
            case 27098:
            case 27099:
            case 27103:
            case 27104:
            case 27178:
            case 27183:
            case 27185:
            case 27237:
            case 27249:
            case 27257:
            case 27260:
            case 27305:
            case 27426:
            case 27428:
            case 27431:
            case 27516:
            case 27521:
            case 27527:
            case 27531:
            case 27538:
            case 27539:
            case 27546:
            case 27553:
            case 27572:
            case 27585:
            case 27586:
            case 27605:
            case 27609:
            case 27617:
            case 27637:
            case 27655:
            case 27668:
            case 27682:
            case 27689:
            case 27698:
            case 27719:
            case 27721:
            case 27748:
            case 27769:
            case 27807:
            case 27809:
            case 27811:
            case 27812:
            case 27813:
            case 27814:
            case 27815:
            case 27816:
            case 27817:
            case 27818:
            case 27870:
            case 27882:
            case 27894:
            case 27895:
            case 27896:
            case 27898:
            case 27899:
            case 27900:
            case 27901:
            case 27902:
            case 27905:
            case 27922:
            case 27964:
            case 27971:
            case 27973:
            case 27974:
            case 27975:
            case 27976:
            case 27977:
            case 27978:
            case 27979:
            case 27981:
            case 27982:
            case 27983:
            case 27984:
            case 27985:
            case 27986:
            case 27987:
            case 27988:
            case 27989:
            case 28034:
            case 28059:
            case 28061:
            case 28062:
            case 28063:
            case 28064:
            case 28065:
            case 28066:
            case 28067:
            case 28068:
            case 28070:
            case 28071:
            case 28072:
            case 28073:
            case 28096:
            case 28170:
            case 28172:
            case 28173:
            case 28174:
            case 28176:
            case 28177:
            case 28180:
            case 28182:
            case 28183:
            case 28286:
            case 28287:
            case 28291:
            case 28293:
            case 28294:
            case 28295:
            case 28375:
            case 28378:
            case 28382:
            case 28383:
            case 28384:
            case 28385:
            case 28386:
            case 28388:
            case 28389:
            case 28390:
            case 28392:
            case 28393:
            case 28394:
            case 28486:
            case 28487:
            case 28491:
            case 28493:
            case 28508:
            case X.to /* 28532 */:
            case 28572:
            case 28625:
            case 28626:
            case 28751:
            case 28781:
            case 28783:
            case 28789:
            case 28798:
            case 28799:
            case 28800:
            case 28809:
            case 28828:
            case 28829:
            case 28857:
            case 28860:
            case 28861:
            case 28865:
            case 28866:
            case 28867:
            case 28891:
            case 28895:
            case 28902:
            case 28903:
            case 28904:
            case 28905:
            case 28907:
            case 28908:
            case 28909:
            case 28949:
            case 28950:
            case 28952:
            case 29233:
            case 29239:
            case 29261:
            case X.fr /* 29286 */:
            case X.ur /* 29301 */:
            case 29306:
            case 29322:
            case 29366:
            case 29367:
            case 29368:
            case 29369:
            case 29384:
            case 29389:
            case 29406:
            case 29420:
            case 29421:
            case 29422:
            case 29423:
            case 29424:
            case 29425:
            case 29426:
            case 29443:
            case 29454:
            case 29461:
            case 29473:
            case 29482:
            case 29483:
            case 29484:
            case 29486:
            case X.ms /* 29549 */:
            case 29585:
            case 29595:
            case 29614:
            case 29615:
            case 29616:
            case 29617:
            case 29626:
            case 29647:
            case 29648:
            case 29649:
            case 29682:
            case 29710:
            case 29711:
            case 29712:
            case 29756:
            case 29814:
            case 29815:
            case 29838:
            case 29906:
            case 29934:
            case 29935:
            case 30005:
            case 30011:
            case 30021:
            case 30068:
            case 30102:
            case 30103:
            case 30111:
            case 30112:
            case 30113:
            case 30124:
            case 30126:
            case 30127:
            case 30129:
            case 30132:
            case 30152:
            case 30153:
            case 30162:
            case 30166:
            case 30184:
            case 30186:
            case 30187:
            case 30213:
            case 30214:
            case 30231:
            case 30232:
            case 30250:
            case 30251:
            case 30270:
            case 30271:
            case 30302:
            case X.cv /* 30307 */:
            case 30315:
            case 30353:
            case 30385:
            case 30386:
            case 30415:
            case 30416:
            case 30417:
            case 30422:
            case 30423:
            case 30424:
            case 30477:
            case 30502:
            case 30529:
            case 30544:
            case 30545:
            case 30610:
            case 30633:
            case 30699:
            case 30710:
            case 30718:
            case 30719:
            case 30720:
            case 30721:
            case 30742:
            case 30743:
            case 30746:
            case 30748:
            case 30778:
            case 30779:
            case 30782:
            case 30784:
            case 30805:
            case 30806:
            case 30807:
            case 30809:
            case 30810:
            case 30830:
            case 30839:
            case 30861:
            case 30875:
            case 30876:
            case 30897:
            case 31036:
            case 31054:
            case X.by /* 31074 */:
            case 31087:
            case 31095:
            case 31096:
            case 31104:
            case 31108:
            case 31109:
            case 31163:
            case 31171:
            case 31174:
            case 31181:
            case 31215:
            case 31216:
            case 31229:
            case 31238:
            case 31246:
            case 31267:
            case 31283:
            case 31313:
            case 31351:
            case 31363:
            case 31373:
            case 31374:
            case 31377:
            case 31388:
            case 31389:
            case 31397:
            case 31398:
            case 31405:
            case 31446:
            case 31454:
            case 31491:
            case 31499:
            case 31508:
            case 31509:
            case 31546:
            case 31548:
            case 31550:
            case 31569:
            case 31578:
            case 31579:
            case 31581:
            case 31609:
            case 31614:
            case 31616:
            case 31635:
            case 31654:
            case 31655:
            case 31656:
            case 31657:
            case 31658:
            case 31659:
            case 31697:
            case 31699:
            case 31726:
            case 31729:
            case 31766:
            case 31809:
            case 31860:
            case 31867:
            case 31900:
            case 31901:
            case 31908:
            case 31914:
            case 31918:
            case 31937:
            case 31943:
            case 32039:
            case 32119:
            case 32415:
            case 32416:
            case 32417:
            case 32418:
            case 32419:
            case 32420:
            case 32421:
            case 32422:
            case 32423:
            case 32424:
            case 32425:
            case 32426:
            case 32427:
            case 32428:
            case 32429:
            case 32431:
            case 32432:
            case 32433:
            case 32434:
            case 32435:
            case 32436:
            case 32437:
            case 32438:
            case 32439:
            case 32440:
            case 32441:
            case 32442:
            case 32444:
            case 32445:
            case 32446:
            case 32447:
            case 32448:
            case 32449:
            case 32450:
            case 32451:
            case 32452:
            case 32453:
            case 32454:
            case 32455:
            case 32456:
            case 32457:
            case 32458:
            case 32459:
            case 32460:
            case 32461:
            case 32462:
            case 32463:
            case 32464:
            case 32465:
            case 32466:
            case 32467:
            case 32468:
            case 32469:
            case 32470:
            case 32471:
            case 32472:
            case 32473:
            case 32474:
            case 32475:
            case 32476:
            case 32477:
            case 32478:
            case 32479:
            case 32480:
            case 32481:
            case 32482:
            case 32483:
            case 32485:
            case 32486:
            case 32487:
            case 32488:
            case 32489:
            case 32490:
            case 32491:
            case 32493:
            case 32494:
            case 32495:
            case 32496:
            case 32497:
            case 32498:
            case 32499:
            case 32500:
            case 32501:
            case 32502:
            case 32503:
            case 32504:
            case 32506:
            case 32507:
            case 32508:
            case 32509:
            case 32510:
            case 32511:
            case 32512:
            case 32513:
            case 32514:
            case 32515:
            case 32516:
            case 32517:
            case 32518:
            case 32519:
            case 32520:
            case 32521:
            case 32522:
            case 32523:
            case 32524:
            case 32525:
            case 32526:
            case 32527:
            case 32529:
            case 32530:
            case 32531:
            case 32532:
            case 32533:
            case 32534:
            case 32535:
            case 32536:
            case 32537:
            case 32538:
            case 32539:
            case 32540:
            case 32541:
            case 32542:
            case 32543:
            case 32544:
            case 32545:
            case 32546:
            case 32547:
            case 32548:
            case 32549:
            case 32550:
            case 32551:
            case 32552:
            case 32553:
            case 32554:
            case 32555:
            case 32556:
            case 32557:
            case 32558:
            case 32559:
            case 32560:
            case 32561:
            case 32562:
            case 32563:
            case 32564:
            case 32565:
            case 32578:
            case 32593:
            case 32599:
            case 32602:
            case 32610:
            case 32628:
            case 32641:
            case 32671:
            case 32673:
            case 32728:
            case 32730:
            case 32802:
            case 32807:
            case 32824:
            case 32827:
            case 32834:
            case 32843:
            case 32844:
            case 32845:
            case 32852:
            case 32873:
            case 32874:
            case 32899:
            case 32928:
            case 32932:
            case 32942:
            case 32948:
            case 32951:
            case 32958:
            case 32959:
            case 32960:
            case 32961:
            case 32966:
            case 32988:
            case 32999:
            case 33000:
            case 33002:
            case 33003:
            case 33014:
            case 33033:
            case 33037:
            case 33039:
            case 33040:
            case 33041:
            case 33043:
            case 33044:
            case 33073:
            case 33078:
            case 33080:
            case 33098:
            case 33100:
            case 33112:
            case 33133:
            case 33147:
            case 33148:
            case 33149:
            case 33150:
            case 33169:
            case 33244:
            case 33286:
            case 33315:
            case 33328:
            case 33329:
            case 33339:
            case 33392:
            case 33395:
            case 33401:
            case 33402:
            case 33410:
            case 33416:
            case 33431:
            case 33436:
            case 33446:
            case 33473:
            case 33479:
            case 33480:
            case 33483:
            case 33484:
            case 33485:
            case 33486:
            case 33487:
            case 33496:
            case 33529:
            case 33550:
            case 33551:
            case 33553:
            case 33556:
            case 33557:
            case 33575:
            case 33606:
            case 33616:
            case 33626:
            case 33627:
            case 33628:
            case 33630:
            case 33631:
            case 33632:
            case 33633:
            case 33635:
            case 33636:
            case 33637:
            case 33638:
            case 33639:
            case 33641:
            case 33642:
            case 33643:
            case 33644:
            case 33645:
            case 33646:
            case 33647:
            case 33713:
            case 33714:
            case 33715:
            case 33716:
            case 33718:
            case 33719:
            case 33720:
            case 33721:
            case 33722:
            case 33724:
            case 33818:
            case 33821:
            case 33828:
            case 33829:
            case 33830:
            case 33831:
            case 33832:
            case 33905:
            case 33927:
            case 33929:
            case 33931:
            case 33932:
            case 34013:
            case 34015:
            case 34016:
            case 34019:
            case 34021:
            case 34022:
            case 34103:
            case 34105:
            case 34106:
            case 34108:
            case 34162:
            case 34164:
            case 34222:
            case 34259:
            case 34383:
            case 34385:
            case 34394:
            case 34412:
            case 34414:
            case 34429:
            case 34430:
            case 34431:
            case 34432:
            case 34433:
            case 34434:
            case 34453:
            case 34461:
            case 34476:
            case 34506:
            case 34510:
            case 34511:
            case 34542:
            case 34544:
            case 34545:
            case 34546:
            case 34547:
            case 34548:
            case 34581:
            case 34583:
            case 34593:
            case 34631:
            case 34632:
            case 34633:
            case 34638:
            case 34684:
            case 34686:
            case 34728:
            case 34767:
            case 34885:
            case 34900:
            case 34917:
            case 34924:
            case 34926:
            case 34948:
            case 34949:
            case 34972:
            case 34989:
            case 35013:
            case 35014:
            case 35042:
            case 35043:
            case 35044:
            case 35045:
            case 35099:
            case 35124:
            case 35265:
            case 35266:
            case 35267:
            case 35268:
            case 35269:
            case 35270:
            case 35271:
            case 35272:
            case 35273:
            case 35274:
            case 35275:
            case 35276:
            case 35278:
            case 35279:
            case 35280:
            case 35281:
            case 35294:
            case 35302:
            case 35311:
            case 35423:
            case 35465:
            case 35466:
            case 35744:
            case 35745:
            case 35746:
            case 35747:
            case 35748:
            case 35749:
            case 35750:
            case 35751:
            case 35752:
            case 35753:
            case 35754:
            case 35755:
            case 35757:
            case 35758:
            case 35759:
            case 35760:
            case 35762:
            case 35763:
            case 35764:
            case 35765:
            case 35766:
            case 35767:
            case 35768:
            case 35769:
            case 35770:
            case 35771:
            case 35772:
            case 35773:
            case 35774:
            case 35775:
            case 35776:
            case 35777:
            case 35778:
            case 35779:
            case 35780:
            case 35781:
            case 35782:
            case 35783:
            case 35784:
            case 35785:
            case 35786:
            case 35787:
            case 35788:
            case 35789:
            case 35790:
            case 35791:
            case 35793:
            case 35794:
            case 35795:
            case 35796:
            case 35797:
            case 35798:
            case 35799:
            case 35800:
            case 35801:
            case 35802:
            case 35803:
            case 35804:
            case 35805:
            case 35806:
            case 35807:
            case 35808:
            case 35809:
            case 35810:
            case 35811:
            case 35812:
            case 35813:
            case 35814:
            case 35815:
            case 35816:
            case 35817:
            case 35819:
            case 35820:
            case 35821:
            case 35822:
            case 35823:
            case 35824:
            case 35825:
            case 35826:
            case 35827:
            case 35828:
            case 35829:
            case 35830:
            case 35831:
            case 35832:
            case 35833:
            case 35834:
            case 35835:
            case 35836:
            case 35837:
            case 35838:
            case 35839:
            case 35840:
            case 35841:
            case 35842:
            case 35843:
            case 35844:
            case 35845:
            case 35846:
            case 35847:
            case 35848:
            case 35849:
            case 35850:
            case 35851:
            case 35852:
            case 35853:
            case 35854:
            case 35855:
            case 35856:
            case 35857:
            case 35858:
            case 35859:
            case 35860:
            case 35861:
            case 35862:
            case 35863:
            case 35864:
            case 35865:
            case 35866:
            case 35867:
            case 35868:
            case 35869:
            case 35870:
            case 35871:
            case 35872:
            case 35873:
            case 35874:
            case 35875:
            case 35876:
            case 35877:
            case 35878:
            case 35879:
            case 35880:
            case 35881:
            case 35882:
            case 35883:
            case 35884:
            case 35885:
            case 35886:
            case 35887:
            case 35888:
            case 35889:
            case 35890:
            case 35891:
            case 35892:
            case 35893:
            case 35894:
            case 35950:
            case 36125:
            case 36126:
            case 36127:
            case 36129:
            case 36130:
            case 36131:
            case 36132:
            case 36133:
            case 36134:
            case 36135:
            case 36136:
            case 36137:
            case 36138:
            case 36139:
            case 36140:
            case 36141:
            case 36142:
            case 36143:
            case 36144:
            case 36145:
            case 36146:
            case 36147:
            case 36148:
            case 36149:
            case 36150:
            case 36151:
            case 36152:
            case 36153:
            case 36154:
            case 36155:
            case 36156:
            case 36157:
            case 36158:
            case 36159:
            case 36160:
            case 36161:
            case 36162:
            case 36163:
            case 36164:
            case 36165:
            case 36166:
            case 36167:
            case 36168:
            case 36169:
            case 36170:
            case 36171:
            case 36172:
            case 36173:
            case 36174:
            case 36175:
            case 36176:
            case 36178:
            case 36179:
            case 36180:
            case 36181:
            case 36182:
            case 36183:
            case 36184:
            case 36185:
            case 36186:
            case 36187:
            case 36188:
            case 36189:
            case 36190:
            case 36192:
            case 36193:
            case 36194:
            case 36195:
            case 36202:
            case 36213:
            case 36214:
            case 36235:
            case 36273:
            case 36280:
            case 36291:
            case 36292:
            case 36310:
            case 36318:
            case 36341:
            case 36343:
            case 36344:
            case 36345:
            case 36347:
            case 36362:
            case 36364:
            case 36394:
            case 36396:
            case 36399:
            case 36433:
            case 36434:
            case 36464:
            case 36479:
            case 36495:
            case 36508:
            case 36527:
            case 36710:
            case 36711:
            case 36712:
            case 36713:
            case 36715:
            case 36716:
            case 36717:
            case 36718:
            case 36719:
            case 36720:
            case 36721:
            case 36722:
            case 36723:
            case 36724:
            case 36725:
            case 36726:
            case 36727:
            case 36728:
            case 36729:
            case 36730:
            case 36731:
            case 36732:
            case 36733:
            case 36734:
            case 36735:
            case 36737:
            case 36738:
            case 36739:
            case 36740:
            case 36741:
            case 36742:
            case 36743:
            case 36744:
            case 36745:
            case 36746:
            case 36747:
            case 36749:
            case 36750:
            case 36751:
            case 36752:
            case 36753:
            case 36755:
            case 36756:
            case 36757:
            case 36758:
            case 36759:
            case 36760:
            case 36761:
            case 36762:
            case 36766:
            case 36777:
            case 36779:
            case 36793:
            case 36797:
            case 36798:
            case 36801:
            case 36807:
            case 36808:
            case 36816:
            case 36824:
            case 36825:
            case 36827:
            case 36828:
            case 36829:
            case 36830:
            case 36831:
            case 36841:
            case 36851:
            case 36866:
            case 36873:
            case 36874:
            case 36882:
            case 36902:
            case 36923:
            case 36951:
            case 36965:
            case 37011:
            case 37021:
            case 37036:
            case 37038:
            case 37049:
            case 37050:
            case 37051:
            case 37060:
            case 37071:
            case 37072:
            case 37073:
            case 37075:
            case 37094:
            case 37095:
            case 37112:
            case 37213:
            case 37233:
            case 37245:
            case 37246:
            case 37247:
            case 37322:
            case 37492:
            case 37550:
            case 37694:
            case 38021:
            case 38022:
            case 38023:
            case 38024:
            case 38025:
            case 38026:
            case 38027:
            case 38028:
            case 38029:
            case 38030:
            case 38031:
            case 38032:
            case 38034:
            case 38035:
            case 38036:
            case 38037:
            case 38038:
            case 38039:
            case 38040:
            case 38041:
            case 38042:
            case 38043:
            case 38045:
            case 38046:
            case 38047:
            case 38048:
            case 38049:
            case 38050:
            case 38051:
            case 38052:
            case 38053:
            case 38054:
            case 38055:
            case 38056:
            case 38057:
            case 38058:
            case 38059:
            case 38060:
            case 38061:
            case 38062:
            case 38063:
            case 38064:
            case 38065:
            case 38066:
            case 38067:
            case 38068:
            case 38069:
            case 38070:
            case 38071:
            case 38072:
            case 38073:
            case 38074:
            case 38075:
            case 38076:
            case 38077:
            case 38078:
            case 38079:
            case 38080:
            case 38081:
            case 38082:
            case 38083:
            case 38084:
            case 38085:
            case 38086:
            case 38088:
            case 38089:
            case 38090:
            case 38091:
            case 38092:
            case 38093:
            case 38094:
            case 38095:
            case 38096:
            case 38097:
            case 38098:
            case 38099:
            case 38101:
            case 38102:
            case 38103:
            case 38104:
            case 38105:
            case 38107:
            case 38108:
            case 38109:
            case 38110:
            case 38111:
            case 38112:
            case 38113:
            case 38114:
            case 38115:
            case 38116:
            case 38117:
            case 38119:
            case 38120:
            case 38121:
            case 38122:
            case 38123:
            case 38124:
            case 38125:
            case 38126:
            case 38127:
            case 38128:
            case 38129:
            case 38130:
            case 38131:
            case 38132:
            case 38133:
            case 38134:
            case 38135:
            case 38136:
            case 38137:
            case 38138:
            case 38140:
            case 38141:
            case 38142:
            case 38143:
            case 38144:
            case 38145:
            case 38146:
            case 38147:
            case 38148:
            case 38149:
            case 38150:
            case 38151:
            case 38152:
            case 38153:
            case 38154:
            case 38155:
            case 38156:
            case 38157:
            case 38158:
            case 38159:
            case 38160:
            case 38161:
            case 38162:
            case 38163:
            case 38164:
            case 38165:
            case 38166:
            case 38167:
            case 38168:
            case 38169:
            case 38170:
            case 38171:
            case 38173:
            case 38174:
            case 38175:
            case 38177:
            case 38178:
            case 38179:
            case 38180:
            case 38181:
            case 38182:
            case 38183:
            case 38184:
            case 38185:
            case 38186:
            case 38187:
            case 38188:
            case 38189:
            case 38190:
            case 38191:
            case 38192:
            case 38193:
            case 38194:
            case 38196:
            case 38197:
            case 38198:
            case 38199:
            case 38200:
            case 38201:
            case 38202:
            case 38203:
            case 38204:
            case 38206:
            case 38207:
            case 38208:
            case 38209:
            case 38210:
            case 38211:
            case 38212:
            case 38213:
            case 38214:
            case 38215:
            case 38217:
            case 38218:
            case 38219:
            case 38220:
            case 38221:
            case 38222:
            case 38223:
            case 38224:
            case 38225:
            case 38226:
            case 38227:
            case 38228:
            case 38230:
            case 38231:
            case 38232:
            case 38233:
            case 38234:
            case 38235:
            case 38236:
            case 38237:
            case 38238:
            case 38239:
            case 38241:
            case 38242:
            case 38243:
            case 38244:
            case 38245:
            case 38246:
            case 38247:
            case 38248:
            case 38249:
            case 38250:
            case 38251:
            case 38252:
            case 38253:
            case 38254:
            case 38255:
            case 38256:
            case 38257:
            case 38258:
            case 38259:
            case 38260:
            case 38262:
            case 38271:
            case 38376:
            case 38377:
            case 38378:
            case 38379:
            case 38381:
            case 38382:
            case 38383:
            case 38384:
            case 38385:
            case 38386:
            case 38387:
            case 38388:
            case 38389:
            case 38390:
            case 38391:
            case 38392:
            case 38393:
            case 38394:
            case 38395:
            case 38396:
            case 38397:
            case 38398:
            case 38399:
            case 38400:
            case 38401:
            case 38402:
            case 38403:
            case 38404:
            case 38405:
            case 38406:
            case 38408:
            case 38409:
            case 38410:
            case 38411:
            case 38412:
            case 38413:
            case 38414:
            case 38415:
            case 38416:
            case 38417:
            case 38418:
            case 38420:
            case 38421:
            case 38422:
            case 38423:
            case 38425:
            case 38426:
            case 38431:
            case 38451:
            case 38452:
            case 38453:
            case 38454:
            case 38469:
            case 38470:
            case 38471:
            case 38472:
            case 38473:
            case 38485:
            case 38503:
            case 38504:
            case 38505:
            case 38543:
            case 38544:
            case 38582:
            case 38589:
            case 38590:
            case 38624:
            case 38643:
            case 38654:
            case 38657:
            case 38701:
            case 38739:
            case 38757:
            case 38801:
            case 38802:
            case 38831:
            case 38886:
            case 38887:
            case 38888:
            case 38889:
            case 38890:
            case 38891:
            case 38892:
            case 38901:
            case 39029:
            case 39030:
            case 39031:
            case 39032:
            case 39033:
            case 39034:
            case 39035:
            case 39036:
            case 39037:
            case 39038:
            case 39039:
            case 39040:
            case 39041:
            case 39042:
            case 39043:
            case 39044:
            case 39045:
            case 39046:
            case 39047:
            case 39048:
            case 39049:
            case 39050:
            case 39051:
            case 39052:
            case 39053:
            case 39055:
            case 39056:
            case 39057:
            case 39059:
            case 39060:
            case 39062:
            case 39063:
            case 39064:
            case 39065:
            case 39066:
            case 39067:
            case 39068:
            case 39069:
            case 39070:
            case 39071:
            case 39072:
            case 39073:
            case 39074:
            case 39076:
            case 39077:
            case 39078:
            case 39079:
            case 39118:
            case 39121:
            case 39122:
            case 39123:
            case 39124:
            case 39125:
            case 39127:
            case 39128:
            case 39129:
            case 39130:
            case 39134:
            case 39144:
            case 39181:
            case 39267:
            case 39269:
            case 39270:
            case 39271:
            case 39272:
            case 39273:
            case 39274:
            case 39275:
            case 39276:
            case 39277:
            case 39278:
            case 39279:
            case 39280:
            case 39281:
            case 39282:
            case 39283:
            case 39284:
            case 39285:
            case 39286:
            case 39287:
            case 39288:
            case 39289:
            case 39290:
            case 39291:
            case 39292:
            case 39293:
            case 39295:
            case 39296:
            case 39297:
            case 39299:
            case 39300:
            case 39301:
            case 39302:
            case 39303:
            case 39304:
            case 39305:
            case 39306:
            case 39307:
            case 39309:
            case 39310:
            case 39311:
            case 39312:
            case 39313:
            case 39314:
            case 39315:
            case 39316:
            case 39317:
            case 39532:
            case 39533:
            case 39534:
            case 39535:
            case 39536:
            case 39537:
            case 39539:
            case 39540:
            case 39541:
            case 39542:
            case 39543:
            case 39544:
            case 39545:
            case 39546:
            case 39547:
            case 39548:
            case 39549:
            case 39550:
            case 39551:
            case 39552:
            case 39553:
            case 39554:
            case 39556:
            case 39557:
            case 39558:
            case 39559:
            case 39560:
            case 39562:
            case 39563:
            case 39564:
            case 39566:
            case 39567:
            case 39568:
            case 39569:
            case 39570:
            case 39571:
            case 39574:
            case 39575:
            case 39576:
            case 39578:
            case 39579:
            case 39580:
            case 39581:
            case 39582:
            case 39583:
            case 39584:
            case 39585:
            case 39586:
            case 39587:
            case 39588:
            case 39589:
            case 39591:
            case 39621:
            case 39627:
            case 39628:
            case 39699:
            case 39751:
            case 39753:
            case 40060:
            case 40061:
            case 40063:
            case 40065:
            case 40066:
            case 40069:
            case 40070:
            case 40071:
            case 40072:
            case 40074:
            case 40075:
            case 40077:
            case 40078:
            case 40079:
            case 40080:
            case 40081:
            case 40082:
            case 40084:
            case 40085:
            case 40086:
            case 40087:
            case 40089:
            case 40090:
            case 40091:
            case 40092:
            case 40093:
            case 40094:
            case 40095:
            case 40096:
            case 40097:
            case 40098:
            case 40099:
            case 40100:
            case 40101:
            case 40102:
            case 40103:
            case 40104:
            case 40105:
            case 40107:
            case 40109:
            case 40110:
            case 40112:
            case 40113:
            case 40114:
            case 40115:
            case 40116:
            case 40117:
            case 40118:
            case 40119:
            case 40120:
            case 40122:
            case 40123:
            case 40124:
            case 40125:
            case 40127:
            case 40129:
            case 40131:
            case 40132:
            case 40133:
            case 40134:
            case 40135:
            case 40138:
            case 40139:
            case 40140:
            case 40141:
            case 40142:
            case 40143:
            case 40144:
            case 40145:
            case 40146:
            case 40147:
            case 40148:
            case 40149:
            case 40150:
            case 40151:
            case 40152:
            case 40153:
            case 40155:
            case 40156:
            case 40157:
            case 40158:
            case 40159:
            case 40162:
            case 40163:
            case 40479:
            case 40480:
            case 40481:
            case 40482:
            case 40483:
            case 40485:
            case 40486:
            case 40487:
            case 40488:
            case 40489:
            case 40490:
            case 40491:
            case 40492:
            case 40493:
            case 40494:
            case 40495:
            case 40496:
            case 40497:
            case 40498:
            case 40499:
            case 40500:
            case 40501:
            case 40502:
            case 40503:
            case 40504:
            case 40505:
            case 40506:
            case 40507:
            case 40508:
            case 40509:
            case 40510:
            case 40511:
            case 40513:
            case 40514:
            case 40515:
            case 40516:
            case 40517:
            case 40518:
            case 40519:
            case 40520:
            case 40521:
            case 40522:
            case 40523:
            case 40524:
            case 40526:
            case 40527:
            case 40528:
            case 40529:
            case 40530:
            case 40533:
            case 40534:
            case 40535:
            case 40536:
            case 40537:
            case 40538:
            case 40539:
            case 40540:
            case 40542:
            case 40545:
            case 40547:
            case 40548:
            case 40549:
            case 40550:
            case 40551:
            case 40552:
            case 40553:
            case 40554:
            case 40555:
            case 40556:
            case 40557:
            case 40559:
            case 40560:
            case 40561:
            case 40563:
            case 40574:
            case 40614:
            case 40632:
            case 40644:
            case 40649:
            case 40673:
            case 40681:
            case 40682:
            case 40702:
            case 40715:
            case 40717:
            case 40761:
            case 40772:
            case 40784:
            case 40785:
            case 40831:
            case 40832:
            case 40835:
            case 40836:
            case 40837:
            case 40838:
            case 40839:
            case 40840:
            case 40841:
            case 40842:
            case 40843:
            case 40844:
            case 40857:
            case 40858:
            case 40859:
            case 40863:
                return true;
            default:
                switch (c) {
                    case 19615:
                    case 19616:
                    case 19617:
                    case 19618:
                    case 19619:
                        return true;
                    default:
                        switch (c) {
                            case 19994:
                            case 19995:
                            case 19996:
                            case 19997:
                                return true;
                            default:
                                return false;
                        }
                }
        }
    }

    private static int pyfv(String str) {
        int length = str.length() - 1;
        int i = length;
        while (i >= 0 && pyfv(str.charAt(i), "ae")) {
            i--;
        }
        if (i >= 0) {
            return i;
        }
        int i2 = length;
        while (i2 >= 0 && pyfv(str.charAt(i2), "o")) {
            i2--;
        }
        if (i2 >= 0) {
            return i2;
        }
        while (length >= 0 && pyfv(str.charAt(length), "iuü")) {
            length--;
        }
        return length;
    }

    private static boolean pyfv(char c, String str) {
        return str.indexOf(c) == -1;
    }

    private static char pyt(int i, char c) {
        if (i == 1) {
            return pyt1(c);
        }
        if (i == 2) {
            return viTs(c);
        }
        if (i == 3) {
            return pyt3(c);
        }
        if (i != 4) {
            return (char) 0;
        }
        return viTf(c);
    }

    static String pyt(String str) {
        String strPyt;
        int length = str.length();
        int i = length - 1;
        char cCharAt = str.charAt(i);
        return (length <= 1 || cCharAt <= '0' || cCharAt >= '5' || (strPyt = pyt(str.substring(0, i), cCharAt - '0')) == null) ? str : strPyt;
    }

    private static String pyt(String str, int i) {
        int iPyfv = pyfv(str);
        if (iPyfv == -1) {
            return null;
        }
        return str.substring(0, iPyfv) + pyt(i, str.charAt(iPyfv)) + str.substring(iPyfv + 1);
    }

    public static boolean pyt(CharSequence charSequence, int i) {
        return M.lc.l(X.zh_PY) && UR.py(charSequence.charAt(0)) && UR.n(charSequence.charAt(i - 1));
    }

    private static char pyt1(char c) {
        if (c == 'a') {
            return (char) 257;
        }
        if (c == 'e') {
            return (char) 275;
        }
        if (c == 'i') {
            return (char) 299;
        }
        if (c == 'o') {
            return (char) 333;
        }
        if (c != 'u') {
            return c != 252 ? (char) 0 : (char) 470;
        }
        return (char) 363;
    }

    private static char pyt3(char c) {
        if (c == 'a') {
            return (char) 462;
        }
        if (c == 'e') {
            return (char) 283;
        }
        if (c == 'i') {
            return (char) 464;
        }
        if (c == 'o') {
            return (char) 466;
        }
        if (c != 'u') {
            return c != 252 ? (char) 0 : (char) 474;
        }
        return (char) 468;
    }

    static char toCJ(char c) {
        switch (c) {
            case 'a':
                return (char) 26085;
            case 'b':
                return (char) 26376;
            case 'c':
                return (char) 37329;
            case 'd':
                return (char) 26408;
            case 'e':
                return (char) 27700;
            case 'f':
                return (char) 28779;
            case 'g':
                return (char) 22303;
            case 'h':
                return (char) 31481;
            case 'i':
                return (char) 25096;
            case 'j':
                return (char) 21313;
            case 'k':
                return (char) 22823;
            case 'l':
                return (char) 20013;
            case 'm':
                return (char) 19968;
            case 'n':
                return (char) 24339;
            case 'o':
                return (char) 20154;
            case 'p':
                return (char) 24515;
            case 'q':
                return (char) 25163;
            case 'r':
                return (char) 21475;
            case 's':
                return (char) 23608;
            case 't':
                return (char) 24319;
            case 'u':
                return (char) 23665;
            case 'v':
                return (char) 22899;
            case 'w':
                return (char) 30000;
            case 'x':
                return (char) 38627;
            case 'y':
                return (char) 21340;
            case 'z':
                return (char) 37325;
            default:
                return (char) 0;
        }
    }

    static char toPuncCJK(char c) {
        if (c == '%') {
            return (char) 65285;
        }
        if (c == '&') {
            return (char) 65286;
        }
        if (c == '(') {
            return (char) 65288;
        }
        if (c == ')') {
            return (char) 65289;
        }
        if (c == ',') {
            if (M.i.hwk) {
                return M.lc.l(X.ja) ? (char) 12289 : (char) 65292;
            }
            return c;
        }
        if (c == 165) {
            return (char) 65509;
        }
        if (c == 171) {
            return (char) 12298;
        }
        if (c == 180) {
            return (char) 65287;
        }
        if (c == 187) {
            return (char) 12299;
        }
        if (c == 8361) {
            return (char) 65510;
        }
        if (c == '.') {
            if (M.i.hwk) {
                return (char) 12290;
            }
            return c;
        }
        if (c == '/') {
            return (char) 65295;
        }
        if (c == 8249) {
            return (char) 12296;
        }
        if (c == 8250) {
            return (char) 12297;
        }
        switch (c) {
            case Suggest.APPROX_MAX_WORD_LENGTH /* 32 */:
                return (fws || M.l.ja()) ? UR.cjksp : c;
            case '!':
                return (char) 65281;
            case '\"':
                return (char) 65282;
            default:
                switch (c) {
                    case ':':
                        return (char) 65306;
                    case ';':
                        return (char) 65307;
                    case '<':
                        return (char) 65308;
                    case '=':
                        return (char) 65309;
                    case '>':
                        return (char) 65310;
                    case '?':
                        return (char) 65311;
                    default:
                        switch (c) {
                            case '[':
                                return (char) 65339;
                            case '\\':
                                return (char) 65340;
                            case ']':
                                return (char) 65341;
                            case '^':
                                return (char) 65342;
                            case '_':
                                return (char) 65343;
                            case '`':
                                return (char) 65344;
                            default:
                                switch (c) {
                                    case '{':
                                        return (char) 65371;
                                    case '|':
                                        return (char) 65372;
                                    case '}':
                                        return (char) 65373;
                                    case '~':
                                        return (char) 65374;
                                    default:
                                        switch (c) {
                                            case 65378:
                                                return (char) 12300;
                                            case 65379:
                                                return (char) 12301;
                                            default:
                                                return c;
                                        }
                                }
                        }
                }
        }
    }

    public static char toSimp(char c) {
        switch (c) {
            case 17329:
                return (char) 17324;
            case 18017:
                return (char) 17996;
            case 18300:
                return (char) 18317;
            case 18759:
                return (char) 18818;
            case 18843:
                return (char) 18870;
            case 18847:
                return (char) 18871;
            case 19575:
                return (char) 19619;
            case 19999:
                return (char) 20002;
            case 20006:
                return (char) 24182;
            case 20094:
            case 24185:
                return (char) 24178;
            case 20098:
                return (char) 20081;
            case 20121:
                return (char) 20120;
            case 20126:
                return (char) 20122;
            case 20295:
                return (char) 20267;
            case 20358:
                return (char) 26469;
            case 20374:
                return (char) 20177;
            case 20406:
                return (char) 20387;
            case 20417:
                return (char) 20451;
            case 20418:
            case 32363:
                return (char) 31995;
            case 20448:
                return (char) 20384;
            case 20480:
                return (char) 20261;
            case 20486:
                return (char) 20457;
            case 20489:
                return (char) 20179;
            case 20491:
                return (char) 20010;
            case 20497:
                return (char) 20204;
            case 20523:
                return (char) 20262;
            case 20553:
                return (char) 20255;
            case 20596:
                return (char) 20391;
            case 20597:
                return (char) 20390;
            case 20605:
            case 20702:
                return (char) 20266;
            case 20625:
                return (char) 26480;
            case 20630:
                return (char) 20263;
            case 20632:
                return (char) 20254;
            case 20633:
                return (char) 22791;
            case 20642:
                return (char) 23478;
            case 20653:
                return (char) 20323;
            case 20655:
                return (char) 20588;
            case 20659:
                return (char) 20256;
            case 20660:
                return (char) 20251;
            case 20661:
                return (char) 20538;
            case 20663:
                return (char) 20260;
            case 20670:
                return (char) 20542;
            case 20674:
                return (char) 20603;
            case 20677:
                return (char) 20165;
            case 20681:
                return (char) 20325;
            case 20689:
                return (char) 20392;
            case 20693:
                return (char) 20166;
            case 20709:
                return (char) 20389;
            case 20712:
                return (char) 20606;
            case 20729:
                return (char) 20215;
            case 20736:
                return (char) 20202;
            case 20738:
                return (char) 20396;
            case 20740:
                return (char) 20159;
            case 20744:
                return (char) 20393;
            case 20745:
                return (char) 20461;
            case 20752:
                return (char) 20647;
            case 20756:
                return (char) 20454;
            case 20757:
                return (char) 20394;
            case 20760:
            case 30433:
                return (char) 23613;
            case 20767:
                return (char) 20607;
            case 20778:
                return (char) 20248;
            case 20786:
                return (char) 20648;
            case 20791:
                return (char) 20458;
            case 20794:
                return (char) 20649;
            case 20795:
                return (char) 20645;
            case 20796:
                return (char) 20456;
            case 20812:
                return (char) 20817;
            case 20818:
                return (char) 20799;
            case 20823:
                return (char) 20822;
            case 20839:
                return (char) 20869;
            case 20841:
                return (char) 20004;
            case 20863:
            case 34269:
                return (char) 33402;
            case 20874:
                return (char) 20876;
            case 20906:
                return (char) 24130;
            case 20941:
                return (char) 20923;
            case 20956:
                return (char) 20955;
            case 20977:
                return (char) 20975;
            case 21029:
            case 24390:
                return (char) 21035;
            case 21034:
                return (char) 21024;
            case 21060:
                return (char) 21037;
            case 21063:
                return (char) 21017;
            case 21067:
                return (char) 20811;
            case 21079:
                return (char) 21036;
            case 21083:
                return (char) 21018;
            case 21085:
                return (char) 21093;
            case 21102:
                return (char) 21072;
            case 21108:
                return (char) 21056;
            case 21109:
                return (char) 21019;
            case 21123:
                return (char) 21010;
            case 21124:
                return (char) 26413;
            case 21127:
                return (char) 21095;
            case 21128:
                return (char) 22140;
            case 21129:
                return (char) 21016;
            case 21130:
                return (char) 21053;
            case 21132:
                return (char) 21055;
            case 21133:
                return (char) 21073;
            case 21137:
                return (char) 21058;
            case 21185:
                return (char) 21170;
            case 21205:
                return (char) 21160;
            case 21209:
                return (char) 21153;
            case 21211:
            case 21235:
                return (char) 21195;
            case 21213:
                return (char) 32988;
            case 21214:
                return (char) 21171;
            case 21218:
                return (char) 21183;
            case 21225:
                return (char) 21210;
            case 21233:
                return (char) 21154;
            case 21237:
                return (char) 21169;
            case 21240:
                return (char) 21149;
            case 21243:
                return (char) 21248;
            case 21293:
                return (char) 21286;
            case 21295:
            case 24409:
                return (char) 27719;
            case 21297:
                return (char) 21294;
            case 21312:
                return (char) 21306;
            case 21332:
                return (char) 21327;
            case 21371:
                return (char) 21364;
            case 21401:
                return (char) 21389;
            case 21408:
            case 24257:
                return (char) 21397;
            case 21421:
                return (char) 21388;
            case 21426:
                return (char) 21385;
            case 21428:
                return (char) 21411;
            case 21443:
                return (char) 21442;
            case 21474:
                return (char) 19995;
            case 21522:
                return (char) 21668;
            case 21555:
                return (char) 21556;
            case 21570:
                return (char) 21525;
            case 21621:
                return (char) 21996;
            case 21692:
                return (char) 21593;
            case 21729:
                return (char) 21592;
            case 21730:
                return (char) 21652;
            case 21764:
                return (char) 21591;
            case 21781:
                return (char) 21795;
            case 21786:
                return (char) 21539;
            case 21839:
                return (char) 38382;
            case 21843:
            case 21855:
                return (char) 21551;
            case 21854:
                return (char) 21713;
            case 21858:
                return (char) 21793;
            case 21914:
                return (char) 21796;
            case 21930:
                return (char) 20007;
            case 21932:
                return (char) 20052;
            case 21934:
                return (char) 21333;
            case 21938:
                return (char) 21727;
            case 21958:
                return (char) 21595;
            case 21959:
                return (char) 21868;
            case 21962:
                return (char) 21789;
            case 21966:
                return (char) 21527;
            case 21978:
                return (char) 21596;
            case 21993:
                return (char) 21794;
            case 22006:
                return (char) 21716;
            case 22022:
            case 27470:
                return (char) 21497;
            case 22029:
                return (char) 21949;
            case 22036:
                return (char) 21589;
            case 22038:
                return (char) 21863;
            case 22039:
                return (char) 23581;
            case 22044:
                return (char) 21787;
            case 22057:
                return (char) 21719;
            case 22062:
                return (char) 21792;
            case 22063:
                return (char) 21880;
            case 22064:
                return (char) 21501;
            case 22069:
                return (char) 21715;
            case 22072:
                return (char) 21586;
            case 22081:
            case 24801:
                return (char) 24694;
            case 22085:
                return (char) 21684;
            case 22099:
                return (char) 22040;
            case 22109:
                return (char) 21661;
            case 22112:
                return (char) 21714;
            case 22117:
                return (char) 21725;
            case 22118:
                return (char) 21717;
            case 22127:
                return (char) 22003;
            case 22130:
                return (char) 21721;
            case 22132:
                return (char) 21943;
            case 22136:
                return (char) 21544;
            case 22137:
            case 30070:
                return (char) 24403;
            case 22144:
                return (char) 21659;
            case 22151:
                return (char) 21523;
            case 22156:
                return (char) 21724;
            case 22165:
                return (char) 22108;
            case 22169:
            case 40807:
                return (char) 21870;
            case 22182:
                return (char) 21590;
            case 22184:
                return (char) 21657;
            case 22190:
                return (char) 21521;
            case 22195:
                return (char) 21950;
            case 22196:
                return (char) 20005;
            case 22198:
                return (char) 22052;
            case 22208:
                return (char) 21869;
            case 22209:
                return (char) 21995;
            case 22210:
                return (char) 22179;
            case 22213:
                return (char) 20865;
            case 22216:
                return (char) 21587;
            case 22217:
                return (char) 21872;
            case 22220:
            case 34311:
                return (char) 33487;
            case 22225:
                return (char) 22065;
            case 22250:
                return (char) 22257;
            case 22279:
                return (char) 22261;
            case 22283:
                return (char) 22269;
            case 22285:
                return (char) 22260;
            case 22290:
                return (char) 22253;
            case 22291:
                return (char) 22278;
            case 22294:
                return (char) 22270;
            case 22296:
            case 31984:
                return (char) 22242;
            case 22384:
                return (char) 22439;
            case 22453:
                return (char) 22511;
            case 22497:
                return (char) 22445;
            case 22518:
            case 22519:
                return (char) 25191;
            case 22533:
                return (char) 22362;
            case 22538:
                return (char) 22441;
            case 22550:
                return (char) 22452;
            case 22557:
                return (char) 22490;
            case 22575:
                return (char) 23591;
            case 22577:
                return (char) 25253;
            case 22580:
                return (char) 22330;
            case 22591:
                return (char) 30897;
            case 22602:
                return (char) 22359;
            case 22603:
                return (char) 33556;
            case 22607:
                return (char) 22450;
            case 22610:
                return (char) 22488;
            case 22615:
                return (char) 28034;
            case 22618:
                return (char) 20898;
            case 22626:
                return (char) 22366;
            case 22628:
                return (char) 22489;
            case 22645:
                return (char) 23576;
            case 22649:
                return (char) 22545;
            case 22666:
                return (char) 22443;
            case 22684:
                return (char) 22368;
            case 22702:
                return (char) 22549;
            case 22707:
                return (char) 22367;
            case 22715:
            case 29254:
                return (char) 22681;
            case 22718:
                return (char) 22438;
            case 22727:
            case 32590:
                return (char) 22363;
            case 22736:
            case 29885:
                return (char) 29626;
            case 22739:
                return (char) 21387;
            case 22744:
                return (char) 22418;
            case 22745:
                return (char) 22329;
            case 22746:
                return (char) 22406;
            case 22750:
                return (char) 22351;
            case 22751:
                return (char) 22404;
            case 22754:
                return (char) 22364;
            case 22761:
                return (char) 22365;
            case 22767:
                return (char) 22766;
            case 22778:
                return (char) 22774;
            case 22781:
            case 22784:
                return (char) 23551;
            case 22816:
                return (char) 22815;
            case 22818:
                return (char) 26790;
            case 22821:
                return (char) 20249;
            case 22846:
                return (char) 22841;
            case 22864:
                return (char) 22850;
            case 22887:
                return (char) 22885;
            case 22889:
                return (char) 22849;
            case 22890:
                return (char) 22842;
            case 22892:
            case 29518:
                return (char) 22870;
            case 22894:
                return (char) 22859;
            case 22941:
                return (char) 22918;
            case 22989:
                return (char) 22999;
            case 23067:
                return (char) 23089;
            case 23105:
                return (char) 23044;
            case 23142:
                return (char) 22919;
            case 23149:
                return (char) 23045;
            case 23207:
                return (char) 23090;
            case 23215:
                return (char) 22955;
            case 23228:
                return (char) 23210;
            case 23229:
                return (char) 22920;
            case 23243:
            case 35018:
                return (char) 34949;
            case 23255:
                return (char) 22954;
            case 23285:
                return (char) 22953;
            case 23291:
                return (char) 23092;
            case 23295:
                return (char) 23155;
            case 23304:
                return (char) 23046;
            case 23307:
                return (char) 23157;
            case 23308:
                return (char) 23047;
            case 23321:
                return (char) 23281;
            case 23329:
                return (char) 23250;
            case 23332:
                return (char) 23351;
            case 23338:
                return (char) 23252;
            case 23344:
                return (char) 23156;
            case 23352:
                return (char) 23158;
            case 23372:
                return (char) 23048;
            case 23403:
                return (char) 23385;
            case 23416:
                return (char) 23398;
            case 23423:
                return (char) 23402;
            case 23470:
                return (char) 23467;
            case 23516:
            case 23527:
                return (char) 23425;
            case 23522:
                return (char) 23517;
            case 23526:
                return (char) 23454;
            case 23529:
                return (char) 23457;
            case 23531:
                return (char) 20889;
            case 23532:
                return (char) 23485;
            case 23541:
                return (char) 23456;
            case 23542:
                return (char) 23453;
            case 23555:
                return (char) 29995;
            case 23559:
                return (char) 23558;
            case 23560:
                return (char) 19987;
            case 23563:
                return (char) 23547;
            case 23565:
                return (char) 23545;
            case 23566:
                return (char) 23548;
            case 23607:
                return (char) 23604;
            case 23622:
                return (char) 23626;
            case 23629:
                return (char) 23608;
            case 23641:
                return (char) 30132;
            case 23644:
                return (char) 23625;
            case 23650:
                return (char) 23649;
            case 23652:
                return (char) 23618;
            case 23656:
                return (char) 23654;
            case 23660:
                return (char) 23646;
            case 23713:
                return (char) 20872;
            case 23796:
                return (char) 23704;
            case 23798:
                return (char) 23707;
            case 23805:
                return (char) 23777;
            case 23821:
                return (char) 23811;
            case 23831:
                return (char) 23703;
            case 23840:
            case 23852:
                return (char) 23741;
            case 23842:
                return (char) 23781;
            case 23859:
                return (char) 23899;
            case 23888:
                return (char) 23706;
            case 23895:
            case 27506:
                return (char) 23681;
            case 23937:
                return (char) 23901;
            case 23940:
                return (char) 23853;
            case 23943:
                return (char) 23702;
            case 23956:
                return (char) 23898;
            case 23959:
                return (char) 23810;
            case 23968:
                return (char) 23780;
            case 23970:
                return (char) 23779;
            case 23975:
                return (char) 23748;
            case 23976:
                return (char) 23747;
            case 23988:
                return (char) 23705;
            case 23992:
                return (char) 23896;
            case 23994:
                return (char) 23725;
            case 23996:
                return (char) 23679;
            case 23997:
                return (char) 23731;
            case 24011:
                return (char) 23743;
            case 24018:
                return (char) 23782;
            case 24020:
                return (char) 24005;
            case 24048:
                return (char) 24047;
            case 24057:
                return (char) 21370;
            case 24101:
                return (char) 24069;
            case 24107:
                return (char) 24072;
            case 24115:
                return (char) 24080;
            case 24118:
                return (char) 24102;
            case 24128:
                return (char) 24103;
            case 24131:
                return (char) 24079;
            case 24151:
                return (char) 24124;
            case 24152:
                return (char) 24123;
            case 24159:
                return (char) 24092;
            case 24163:
                return (char) 24065;
            case 24171:
                return (char) 24110;
            case 24172:
                return (char) 24113;
            case 24190:
                return (char) 20960;
            case 24235:
                return (char) 24211;
            case 24258:
                return (char) 21410;
            case 24260:
                return (char) 21417;
            case 24264:
                return (char) 21414;
            case 24270:
                return (char) 24252;
            case 24282:
                return (char) 21416;
            case 24285:
                return (char) 21422;
            case 24287:
                return (char) 24217;
            case 24288:
                return (char) 21378;
            case 24289:
                return (char) 24209;
            case 24290:
                return (char) 24223;
            case 24291:
                return (char) 24191;
            case 24297:
                return (char) 24298;
            case 24300:
                return (char) 24208;
            case 24307:
                return (char) 21381;
            case 24371:
                return (char) 24362;
            case 24373:
                return (char) 24352;
            case 24375:
                return (char) 24378;
            case 24392:
                return (char) 24377;
            case 24396:
            case 28720:
                return (char) 24357;
            case 24398:
                return (char) 24367;
            case 24421:
                return (char) 24422;
            case 24460:
                return (char) 21518;
            case 24465:
                return (char) 24452;
            case 24478:
                return (char) 20174;
            case 24480:
                return (char) 24469;
            case 24489:
            case 35079:
                return (char) 22797;
            case 24501:
                return (char) 24449;
            case 24505:
                return (char) 24443;
            case 24629:
                return (char) 25015;
            case 24677:
                return (char) 32827;
            case 24709:
                return (char) 24742;
            case 24757:
                return (char) 24581;
            case 24758:
                return (char) 38391;
            case 24817:
                return (char) 24700;
            case 24818:
                return (char) 24701;
            case 24827:
                return (char) 24699;
            case 24859:
                return (char) 29233;
            case 24860:
                return (char) 24812;
            case 24872:
            case X.da /* 24932 */:
                return (char) 24747;
            case 24884:
                return (char) 24582;
            case 24887:
                return (char) 24698;
            case 24894:
                return (char) 24574;
            case 24907:
                return (char) 24577;
            case 24909:
                return (char) 24864;
            case 24920:
                return (char) 24808;
            case 24922:
                return (char) 24813;
            case 24927:
                return (char) 24696;
            case X.ca /* 24931 */:
                return (char) 24815;
            case X.ja /* 24938 */:
                return (char) 24580;
            case X.ka /* 24939 */:
                return (char) 24578;
            case 24942:
                return (char) 34385;
            case X.sa /* 24947 */:
                return (char) 24749;
            case 24950:
                return (char) 24198;
            case 24962:
                return (char) 24551;
            case 24970:
                return (char) 24811;
            case 24976:
                return (char) 24604;
            case 24977:
                return (char) 20973;
            case 24978:
                return (char) 24870;
            case 24986:
                return (char) 24814;
            case 24996:
                return (char) 24868;
            case 25003:
                return (char) 24751;
            case 25006:
                return (char) 24579;
            case 25010:
                return (char) 23466;
            case 25014:
                return (char) 24518;
            case 25031:
                return (char) 24691;
            case 25033:
                return (char) 24212;
            case 25036:
                return (char) 24639;
            case 25037:
                return (char) 25044;
            case 25054:
            case 28635:
            case 30663:
                return (char) 33945;
            case 25055:
                return (char) 24636;
            case 25059:
                return (char) 25041;
            case 25064:
                return (char) 24697;
            case 25074:
                return (char) 24809;
            case 25078:
                return (char) 25042;
            case 25079:
                return (char) 24576;
            case 25080:
                return (char) 24748;
            case 25082:
                return (char) 24527;
            case 25084:
                return (char) 24807;
            case 25086:
                return (char) 24913;
            case 25088:
                return (char) 24651;
            case 25095:
                return (char) 25094;
            case 25108:
                return (char) 25099;
            case 25127:
                return (char) 25111;
            case 25129:
                return (char) 25132;
            case 25136:
                return (char) 25112;
            case 25138:
                return (char) 25103;
            case 25142:
                return (char) 25143;
            case 25185:
                return (char) 25190;
            case 25291:
                return (char) 25243;
            case 25406:
                return (char) 25375;
            case 25448:
                return (char) 33293;
            case 25451:
                return (char) 25194;
            case 25458:
                return (char) 21367;
            case 25475:
                return (char) 25195;
            case 25476:
                return (char) 25249;
            case 25478:
                return (char) 14799;
            case 25495:
                return (char) 25372;
            case 25497:
                return (char) 25379;
            case 25499:
                return (char) 25346;
            case 25536:
                return (char) 25315;
            case 25562:
                return (char) 25196;
            case 25563:
                return (char) 25442;
            case 25582:
                return (char) 25381;
            case 25613:
                return (char) 25439;
            case 25622:
                return (char) 25671;
            case 25623:
                return (char) 25443;
            case 25654:
                return (char) 25250;
            case 25681:
                return (char) 25524;
            case 25692:
                return (char) 25532;
            case 25695:
                return (char) 25602;
            case 25699:
                return (char) 25592;
            case 25711:
                return (char) 25370;
            case X.sd /* 25715 */:
                return (char) 25248;
            case 25718:
                return (char) 25247;
            case 25722:
                return (char) 25240;
            case 25723:
                return (char) 25530;
            case 25736:
                return (char) 25438;
            case 25743:
                return (char) 25382;
            case 25744:
                return (char) 25745;
            case 25747:
                return (char) 25376;
            case 25754:
                return (char) 25467;
            case 25759:
                return (char) 25378;
            case 25763:
                return (char) 25528;
            case 25765:
                return (char) 25320;
            case 25771:
                return (char) 25242;
            case 25778:
                return (char) 25169;
            case 25779:
                return (char) 25599;
            case 25787:
                return (char) 25374;
            case 25790:
                return (char) 25373;
            case 25791:
                return (char) 25441;
            case 25793:
                return (char) 25317;
            case 25796:
                return (char) 25523;
            case 25799:
                return (char) 25321;
            case 25802:
                return (char) 20987;
            case 25803:
                return (char) 25377;
            case 25811:
                return (char) 14815;
            case 25812:
                return (char) 25285;
            case 25818:
                return (char) 25454;
            case 25824:
                return (char) 25380;
            case 25836:
                return (char) 25311;
            case 25839:
                return (char) 25672;
            case 25840:
                return (char) 25319;
            case 25841:
                return (char) 25601;
            case 25842:
                return (char) 25527;
            case 25844:
                return (char) 25193;
            case 25847:
                return (char) 25783;
            case 25849:
            case 25892:
                return (char) 25674;
            case 25850:
            case 35180:
                return (char) 25670;
            case 25851:
                return (char) 25822;
            case 25852:
                return (char) 25784;
            case 25854:
                return (char) 25200;
            case 25860:
                return (char) 25669;
            case 25862:
                return (char) 25781;
            case 25871:
                return (char) 25314;
            case 25876:
                return (char) 25318;
            case 25878:
                return (char) 25732;
            case 25881:
                return (char) 25600;
            case 25883:
                return (char) 25786;
            case 25884:
                return (char) 25658;
            case 25885:
                return (char) 25668;
            case 25890:
                return (char) 25874;
            case 25891:
                return (char) 25371;
            case 25898:
                return (char) 25605;
            case 25900:
                return (char) 25597;
            case 25943:
                return (char) 36133;
            case 25944:
                return (char) 21465;
            case 25973:
                return (char) 25932;
            case 25976:
                return (char) 25968;
            case 25986:
                return (char) 25947;
            case 25987:
                return (char) 27609;
            case 26005:
                return (char) 26003;
            case 26028:
                return (char) 26025;
            case 26039:
                return (char) 26029;
            case 26044:
                return (char) 20110;
            case 26178:
                return (char) 26102;
            case 26185:
                return (char) 26187;
            case 26205:
                return (char) 26172;
            case 26248:
                return (char) 26197;
            case 26249:
                return (char) 26198;
            case 26264:
                return (char) 26104;
            case 26274:
                return (char) 30021;
            case 26283:
                return (char) 26242;
            case 26308:
                return (char) 26196;
            case 26310:
            case 27511:
                return (char) 21382;
            case 26311:
                return (char) 26137;
            case 26313:
                return (char) 26195;
            case 26326:
                return (char) 26279;
            case 26336:
                return (char) 26103;
            case 26344:
                return (char) 26173;
            case 26348:
                return (char) 26194;
            case 26360:
                return (char) 20070;
            case 26371:
                return (char) 20250;
            case 26407:
                return (char) 32999;
            case 26481:
                return (char) 19996;
            case 26613:
                return (char) 26629;
            case 26772:
                return (char) 26624;
            case 26776:
                return (char) 26535;
            case 26781:
                return (char) 26465;
            case 26783:
                return (char) 26541;
            case 26820:
                return (char) 24323;
            case 26838:
                return (char) 26536;
            case 26839:
                return (char) 26531;
            case 26847:
                return (char) 26635;
            case 26849:
                return (char) 15182;
            case 26855:
                return (char) 26632;
            case 26860:
                return (char) 26698;
            case 26866:
                return (char) 26646;
            case 26895:
                return (char) 26720;
            case 26930:
                return (char) 15183;
            case 26954:
                return (char) 26472;
            case 26963:
                return (char) 26539;
            case X.hi /* 26984 */:
                return (char) 26722;
            case X.mi /* 26989 */:
                return (char) 19994;
            case 26997:
                return (char) 26497;
            case 27030:
                return (char) 35895;
            case 27050:
                return (char) 26473;
            case 27054:
                return (char) 33635;
            case 27071:
                return (char) 26724;
            case 27083:
                return (char) 26500;
            case 27085:
                return (char) 26538;
            case 27111:
                return (char) 26912;
            case 27112:
                return (char) 26881;
            case 27123:
                return (char) 26728;
            case 27137:
                return (char) 26729;
            case 27138:
                return (char) 20048;
            case 27141:
                return (char) 26526;
            case 27155:
                return (char) 27004;
            case 27161:
                return (char) 26631;
            case 27166:
                return (char) 26530;
            case 27171:
                return (char) 26679;
            case 27192:
                return (char) 26420;
            case 27193:
                return (char) 26641;
            case 27194:
                return (char) 26726;
            case 27208:
                return (char) 26721;
            case 27211:
                return (char) 26725;
            case 27231:
                return (char) 26426;
            case 27234:
                return (char) 26925;
            case 27243:
                return (char) 27178;
            case 27265:
                return (char) 27305;
            case 27273:
                return (char) 26621;
            case 27284:
                return (char) 26723;
            case 27292:
                return (char) 26727;
            case 27295:
                return (char) 27098;
            case 27298:
                return (char) 26816;
            case 27299:
                return (char) 27183;
            case 27311:
            case 33274:
            case 39089:
                return (char) 21488;
            case 27315:
                return (char) 27103;
            case 27320:
                return (char) 26592;
            case 27323:
                return (char) 27099;
            case 27326:
                return (char) 33496;
            case 27331:
                return (char) 26588;
            case 27347:
                return (char) 27257;
            case 27354:
                return (char) 27016;
            case 27355:
                return (char) 26633;
            case 27357:
                return (char) 26911;
            case 27358:
                return (char) 27260;
            case 27359:
                return (char) 26638;
            case 27365:
                return (char) 27249;
            case 27367:
                return (char) 27104;
            case 27368:
                return (char) 26636;
            case 27370:
                return (char) 26533;
            case 27371:
                return (char) 27237;
            case 27372:
                return (char) 27015;
            case 27379:
                return (char) 26634;
            case 27384:
                return (char) 27017;
            case 27387:
                return (char) 27185;
            case 27396:
                return (char) 26639;
            case 27402:
                return (char) 26435;
            case 27407:
                return (char) 26916;
            case 27410:
                return (char) 26686;
            case 27414:
                return (char) 27012;
            case 27422:
                return (char) 26818;
            case 27453:
                return (char) 38054;
            case 27472:
                return (char) 27431;
            case 27487:
                return (char) 27428;
            case X.ak /* 27489 */:
                return (char) 27426;
            case 27512:
                return (char) 24402;
            case 27519:
                return (char) 27521;
            case 27544:
                return (char) 27531;
            case 27550:
                return (char) 27538;
            case 27556:
                return (char) 27527;
            case 27560:
                return (char) 15470;
            case 27563:
                return (char) 27546;
            case 27566:
                return (char) 27539;
            case 27567:
                return (char) 27553;
            case 27570:
                return (char) 27516;
            case 27578:
                return (char) 26432;
            case 27580:
                return (char) 22771;
            case 27584:
                return (char) 27585;
            case 27590:
                return (char) 27572;
            case 27647:
                return (char) 27637;
            case 27656:
                return (char) 27617;
            case 27660:
                return (char) 27655;
            case 27683:
                return (char) 27668;
            case 27691:
                return (char) 27682;
            case 27692:
                return (char) 27689;
            case 27699:
                return (char) 27698;
            case 27705:
                return (char) 20988;
            case 27770:
                return (char) 20915;
            case 27794:
                return (char) 27809;
            case 27841:
                return (char) 20917;
            case 27958:
                return (char) 27769;
            case 28025:
                return (char) 27971;
            case 28039:
                return (char) 27902;
            case 28092:
                return (char) 20937;
            case 28114:
                return (char) 20932;
            case 28122:
                return (char) 27882;
            case 28133:
                return (char) 28172;
            case 28136:
                return (char) 20928;
            case 28138:
                return (char) 27814;
            case 28149:
                return (char) 28170;
            case 28150:
                return (char) 28062;
            case 28154:
                return (char) 27973;
            case 28185:
                return (char) 28067;
            case 28187:
                return (char) 20943;
            case 28194:
                return (char) 27816;
            case 28198:
                return (char) 28065;
            case 28204:
                return (char) 27979;
            case 28222:
                return (char) 27985;
            case 28234:
                return (char) 20945;
            case 28254:
                return (char) 27976;
            case 28259:
                return (char) 24845;
            case X.gn /* 28263 */:
                return (char) 28044;
            case 28271:
                return (char) 27748;
            case 28296:
                return (char) 27817;
            case 28310:
                return (char) 20934;
            case 28317:
                return (char) 27807;
            case 28331:
                return (char) 28201;
            case 28334:
                return (char) 27977;
            case 28339:
                return (char) 28066;
            case 28356:
                return (char) 27815;
            case 28357:
                return (char) 28781;
            case 28364:
                return (char) 28068;
            case 28366:
                return (char) 33637;
            case 28396:
                return (char) 27818;
            case 28399:
                return (char) 28382;
            case 28402:
                return (char) 28183;
            case 28407:
            case 40565:
                return (char) 21348;
            case 28408:
                return (char) 27986;
            case 28411:
                return (char) 27984;
            case 28414:
                return (char) 28378;
            case 28415:
                return (char) 28385;
            case 28417:
                return (char) 28180;
            case 28426:
                return (char) 28295;
            case 28442:
                return (char) 27812;
            case 28450:
                return (char) 27721;
            case 28451:
                return (char) 28063;
            case 28460:
                return (char) 28173;
            case 28466:
                return (char) 28072;
            case 28469:
                return (char) 28294;
            case 28472:
                return (char) 28176;
            case 28479:
                return (char) 27974;
            case 28481:
                return (char) 39053;
            case 28497:
                return (char) 27900;
            case 28500:
                return (char) 27905;
            case 28507:
                return (char) 28508;
            case 28516:
                return (char) 28070;
            case 28527:
                return (char) 27988;
            case 28528:
                return (char) 28291;
            case X.wo /* 28535 */:
                return (char) 28375;
            case 28543:
                return (char) 28064;
            case 28544:
                return (char) 28073;
            case 28550:
                return (char) 27975;
            case 28551:
                return (char) 28061;
            case 28567:
                return (char) 28071;
            case 28576:
                return (char) 28177;
            case 28580:
                return (char) 27901;
            case 28582:
                return (char) 28394;
            case 28585:
                return (char) 27894;
            case 28590:
                return (char) 27981;
            case 28593:
                return (char) 28096;
            case 28606:
                return (char) 15584;
            case 28609:
                return (char) 27978;
            case 28611:
                return (char) 27987;
            case 28629:
                return (char) 28287;
            case 28632:
                return (char) 27870;
            case 28636:
                return (char) 27989;
            case 28639:
                return (char) 27982;
            case 28644:
                return (char) 28059;
            case 28651:
                return (char) 28389;
            case 28656:
                return (char) 28493;
            case 28657:
                return (char) 28392;
            case 28666:
                return (char) 28293;
            case 28668:
                return (char) 27898;
            case 28670:
                return (char) 28388;
            case 28677:
                return (char) 28386;
            case 28678:
                return (char) 28174;
            case 28681:
                return (char) 27899;
            case 28683:
                return (char) 27784;
            case 28687:
                return (char) 27983;
            case 28693:
                return (char) 28626;
            case 28696:
                return (char) 27896;
            case 28701:
                return (char) 27813;
            case 28703:
                return (char) 28487;
            case 28704:
                return (char) 28486;
            case 28710:
                return (char) 28532;
            case 28711:
                return (char) 27895;
            case 28712:
                return (char) 28625;
            case 28722:
                return (char) 28491;
            case 28734:
                return (char) 28572;
            case 28739:
                return (char) 27811;
            case 28740:
                return (char) 28384;
            case 28753:
                return (char) 27922;
            case 28757:
                return (char) 28435;
            case 28760:
                return (char) 28393;
            case 28765:
                return (char) 28751;
            case 28771:
                return (char) 28286;
            case 28772:
                return (char) 28390;
            case 28775:
            case X.ip /* 28777 */:
                return (char) 28383;
            case 28797:
                return (char) 28798;
            case 28858:
            case 29234:
                return (char) 20026;
            case 28879:
                return (char) 20044;
            case 28916:
                return (char) 28867;
            case 28961:
                return (char) 26080;
            case 29001:
                return (char) 28860;
            case 29010:
                return (char) 28828;
            case 29017:
                return (char) 28895;
            case 29026:
                return (char) 33557;
            case 29029:
                return (char) 28949;
            case 29033:
                return (char) 28902;
            case 29036:
                return (char) 28800;
            case 29074:
                return (char) 33639;
            case 29079:
                return (char) 28829;
            case 29105:
                return (char) 28909;
            case 29118:
                return (char) 28861;
            case 29121:
                return (char) 28904;
            case 29128:
                return (char) 28783;
            case 29129:
                return (char) 28822;
            case 29138:
                return (char) 28903;
            case 29145:
                return (char) 28907;
            case 29148:
                return (char) 28950;
            case 29151:
                return (char) 33829;
            case 29158:
                return (char) 28799;
            case 29165:
                return (char) 28891;
            case 29172:
                return (char) 28905;
            case 29180:
                return (char) 28908;
            case 29182:
                return (char) 28952;
            case 29197:
                return (char) 28865;
            case 29200:
                return (char) 28809;
            case 29211:
                return (char) 28866;
            case 29229:
                return (char) 20105;
            case 29242:
                return (char) 29239;
            case 29246:
                return (char) 23572;
            case 29247:
                return (char) 20012;
            case 29272:
                return (char) 29261;
            case 29309:
                return (char) 29301;
            case 29334:
                return (char) 33638;
            case 29339:
                return (char) 29286;
            case 29346:
                return (char) 29322;
            case 29351:
                return (char) 29306;
            case 29376:
                return (char) 29366;
            case 29433:
                return (char) 29421;
            case 29437:
                return (char) 29384;
            case 29465:
                return (char) 29424;
            case 29494:
                return (char) 29369;
            case 29499:
                return (char) 29426;
            case 29505:
                return (char) 29368;
            case 29508:
                return (char) 29425;
            case 29509:
                return (char) 29422;
            case 29544:
                return (char) 29420;
            case 29546:
                return (char) 29423;
            case X.ks /* 29547 */:
                return (char) 29443;
            case X.ps /* 29552 */:
                return (char) 29406;
            case 29554:
            case 31339:
                return (char) 33719;
            case 29557:
                return (char) 29454;
            case 29559:
                return (char) 29367;
            case 29560:
                return (char) 20861;
            case 29562:
                return (char) 29549;
            case 29563:
                return (char) 29486;
            case 29564:
                return (char) 29461;
            case 29568:
                return (char) 29473;
            case 29608:
                return (char) 29647;
            case 29694:
                return (char) 29616;
            case 29754:
                return (char) 29648;
            case 29759:
                return (char) 29682;
            case 29769:
                return (char) 29641;
            case 29771:
                return (char) 29614;
            case 29795:
                return (char) 29712;
            case 29796:
                return (char) 29814;
            case X.it /* 29801 */:
                return (char) 33721;
            case 29802:
                return (char) 29595;
            case 29810:
                return (char) 29617;
            case 29833:
                return (char) 29711;
            case 29857:
                return (char) 29710;
            case 29859:
                return (char) 29585;
            case 29862:
                return (char) 29815;
            case 29872:
                return (char) 29615;
            case 29887:
                return (char) 29831;
            case 29898:
                return (char) 29756;
            case 29903:
                return (char) 29649;
            case 29908:
                return (char) 29838;
            case 29914:
                return (char) 29906;
            case 29964:
                return (char) 29935;
            case 29973:
                return (char) 29934;
            case 29986:
            case 29987:
                return (char) 20135;
            case 30045:
                return (char) 20137;
            case 30050:
                return (char) 27605;
            case X.ku /* 30059 */:
                return (char) 30011;
            case 30064:
                return (char) 24322;
            case 30087:
                return (char) 30068;
            case 30090:
                return (char) 21472;
            case 30169:
                return (char) 30153;
            case 30210:
                return (char) 30166;
            case 30219:
                return (char) 30127;
            case 30221:
                return (char) 30113;
            case 30227:
                return (char) 30186;
            case 30238:
                return (char) 30231;
            case 30241:
                return (char) 30126;
            case 30247:
                return (char) 30111;
            case 30254:
                return (char) 30214;
            case 30266:
            case 30267:
                return (char) 30232;
            case 30274:
                return (char) 30103;
            case 30278:
                return (char) 30184;
            case 30279:
                return (char) 30187;
            case 30281:
                return (char) 30213;
            case 30296:
                return (char) 30112;
            case 30303:
                return (char) 30250;
            case 30305:
                return (char) 30196;
            case 30306:
                return (char) 30162;
            case X.dv /* 30308 */:
                return (char) 30102;
            case 30309:
                return (char) 30151;
            case 30311:
            case 39681:
                return (char) 30124;
            case 30313:
                return (char) 30302;
            case X.lv /* 30316 */:
                return (char) 30307;
            case X.mv /* 30317 */:
                return (char) 30271;
            case X.nv /* 30318 */:
                return (char) 30270;
            case 30320:
                return (char) 30152;
            case 30321:
                return (char) 30251;
            case 30322:
                return (char) 30315;
            case 30332:
            case 39662:
                return (char) 21457;
            case 30362:
                return (char) 30353;
            case 30384:
                return (char) 30129;
            case 30392:
                return (char) 30386;
            case 30394:
                return (char) 30385;
            case 30428:
                return (char) 30423;
            case 30430:
                return (char) 30415;
            case 30435:
                return (char) 30417;
            case 30436:
                return (char) 30424;
            case 30439:
                return (char) 21346;
            case 30501:
                return (char) 30502;
            case 30526:
            case 34886:
                return (char) 20247;
            case 30543:
                return (char) 22256;
            case 30556:
                return (char) 30529;
            case 30558:
                return (char) 30544;
            case 30616:
                return (char) 30477;
            case 30620:
                return (char) 16470;
            case 30622:
                return (char) 30610;
            case 30637:
                return (char) 20102;
            case 30652:
                return (char) 30545;
            case 30682:
                return (char) 30633;
            case 30703:
                return (char) 30699;
            case 30787:
                return (char) 26417;
            case 30820:
                return (char) 30806;
            case 30824:
                return (char) 30743;
            case 30831:
                return (char) 30746;
            case 30889:
                return (char) 30805;
            case 30893:
                return (char) 30720;
            case 30904:
                return (char) 30748;
            case 30906:
                return (char) 30830;
            case 30908:
                return (char) 30721;
            case 30929:
                return (char) 30809;
            case 30938:
                return (char) 30742;
            case 30947:
                return (char) 30876;
            case 30951:
                return (char) 30875;
            case 30959:
                return (char) 30710;
            case 30973:
                return (char) 30807;
            case 30980:
                return (char) 30810;
            case 30990:
                return (char) 30784;
            case 31001:
                return (char) 30861;
            case 31014:
                return (char) 30719;
            case 31018:
                return (char) 30778;
            case 31019:
                return (char) 30782;
            case 31020:
                return (char) 30718;
            case 31025:
                return (char) 30779;
            case 31063:
            case 34937:
            case 38587:
                return (char) 21482;
            case 31103:
                return (char) 31108;
            case 31117:
                return (char) 31096;
            case 31118:
                return (char) 31087;
            case 31125:
                return (char) 31054;
            case 31142:
                return (char) 24481;
            case 31146:
                return (char) 31109;
            case 31150:
                return (char) 31036;
            case 31152:
                return (char) 31074;
            case 31153:
                return (char) 31095;
            case 31167:
                return (char) 31171;
            case 31176:
                return (char) 31868;
            case 31237:
                return (char) 31246;
            case 31240:
                return (char) 31174;
            case 31263:
                return (char) 31104;
            case 31278:
                return (char) 31181;
            case 31281:
                return (char) 31216;
            case 31303:
                return (char) 16735;
            case 31308:
                return (char) 31267;
            case 31309:
                return (char) 31215;
            case 31310:
                return (char) 39062;
            case X.az /* 31329 */:
                return (char) 31313;
            case 31330:
                return (char) 31229;
            case 31337:
                return (char) 31283;
            case X.mz /* 31341 */:
                return (char) 31238;
            case 31401:
                return (char) 31389;
            case 31402:
                return (char) 27964;
            case 31406:
                return (char) 31351;
            case 31407:
                return (char) 31377;
            case 31413:
                return (char) 31374;
            case 31414:
                return (char) 31405;
            case 31418:
                return (char) 31397;
            case 31428:
                return (char) 31388;
            case 31429:
                return (char) 31373;
            case 31431:
                return (char) 31398;
            case 31432:
                return (char) 28790;
            case 31434:
                return (char) 31363;
            case 31466:
            case 35918:
                return (char) 31446;
            case 31478:
                return (char) 31454;
            case 31558:
                return (char) 31508;
            case 31565:
                return (char) 31499;
            case 31591:
                return (char) 31509;
            case 31627:
                return (char) 31546;
            case 31631:
                return (char) 31581;
            case 31680:
                return (char) 33410;
            case 31684:
                return (char) 33539;
            case 31689:
                return (char) 31569;
            case 31691:
                return (char) 31655;
            case 31716:
                return (char) 31491;
            case 31721:
                return (char) 31579;
            case 31731:
                return (char) 31578;
            case 31744:
                return (char) 31654;
            case 31757:
                return (char) 31699;
            case 31774:
                return (char) 31658;
            case 31777:
                return (char) 31616;
            case 31779:
                return (char) 31697;
            case 31787:
                return (char) 31659;
            case 31799:
                return (char) 27280;
            case 31805:
            case 31844:
                return (char) 31614;
            case 31806:
                return (char) 24088;
            case 31811:
                return (char) 31726;
            case 31820:
                return (char) 31609;
            case 31833:
                return (char) 31635;
            case 31836:
                return (char) 31656;
            case 31839:
                return (char) 31809;
            case 31840:
                return (char) 31548;
            case 31849:
                return (char) 31550;
            case 31850:
                return (char) 31766;
            case 31852:
                return (char) 31729;
            case 31854:
                return (char) 31657;
            case 31858:
                return (char) 21505;
            case 31925:
                return (char) 31908;
            case 31965:
                return (char) 31937;
            case 31966:
                return (char) 31914;
            case 31975:
                return (char) 31918;
            case 31986:
                return (char) 31901;
            case 31988:
                return (char) 31860;
            case 31990:
                return (char) 31900;
            case 31998:
                return (char) 32416;
            case 32000:
                return (char) 32426;
            case 32002:
                return (char) 32419;
            case 32004:
                return (char) 32422;
            case 32005:
                return (char) 32418;
            case 32006:
                return (char) 32417;
            case 32007:
                return (char) 32421;
            case 32008:
                return (char) 32424;
            case 32009:
                return (char) 32427;
            case 32011:
                return (char) 32441;
            case 32013:
                return (char) 32435;
            case 32016:
                return (char) 32445;
            case 32019:
                return (char) 32446;
            case 32020:
                return (char) 32431;
            case 32021:
                return (char) 32432;
            case 32022:
                return (char) 32444;
            case 32023:
                return (char) 32433;
            case 32025:
                return (char) 32440;
            case 32026:
                return (char) 32423;
            case 32027:
                return (char) 32439;
            case 32028:
                return (char) 32429;
            case 32029:
                return (char) 32436;
            case 32033:
                return (char) 32442;
            case 32044:
                return (char) 17207;
            case 32046:
                return (char) 25166;
            case 32048:
                return (char) 32454;
            case 32049:
                return (char) 32450;
            case 32050:
            case 32079:
                return (char) 32449;
            case 32051:
                return (char) 32453;
            case 32057:
                return (char) 32461;
            case 32058:
                return (char) 32448;
            case 32060:
                return (char) 32459;
            case 32063:
                return (char) 32464;
            case 32064:
                return (char) 32460;
            case 32066:
                return (char) 32456;
            case 32068:
                return (char) 32452;
            case 32070:
                return (char) 32458;
            case 32078:
                return (char) 32471;
            case 32080:
                return (char) 32467;
            case 32085:
            case 32118:
                return (char) 32477;
            case 32091:
            case 32295:
                return (char) 32486;
            case 32093:
                return (char) 32468;
            case 32094:
                return (char) 32478;
            case 32097:
                return (char) 32476;
            case 32098:
                return (char) 32474;
            case 32102:
                return (char) 32473;
            case 32104:
                return (char) 32466;
            case 32112:
                return (char) 32470;
            case 32113:
                return (char) 32479;
            case 32114:
                return (char) 19997;
            case 32115:
                return (char) 32475;
            case 32121:
                return (char) 32482;
            case 32129:
                return (char) 32465;
            case 32131:
                return (char) 32481;
            case 32134:
                return (char) 32480;
            case 32136:
                return (char) 32488;
            case 32137:
            case 32353:
                return (char) 32483;
            case 32143:
                return (char) 32485;
            case 32147:
                return (char) 32463;
            case 32156:
                return (char) 32508;
            case 32158:
                return (char) 32525;
            case 32160:
            case 32209:
                return (char) 32511;
            case 32162:
                return (char) 32504;
            case 32163:
                return (char) 32507;
            case 32171:
            case 32218:
                return (char) 32447;
            case 32172:
                return (char) 32502;
            case 32173:
                return (char) 32500;
            case 32176:
                return (char) 32510;
            case 32177:
                return (char) 32434;
            case 32178:
                return (char) 32593;
            case 32179:
            case 32323:
                return (char) 32503;
            case 32180:
                return (char) 32512;
            case 32184:
                return (char) 32438;
            case 32185:
                return (char) 32506;
            case 32186:
                return (char) 32494;
            case 32187:
                return (char) 32509;
            case 32189:
                return (char) 32496;
            case 32190:
                return (char) 32491;
            case 32191:
                return (char) 32501;
            case 32196:
                return (char) 32498;
            case 32199:
                return (char) 32513;
            case 32202:
                return (char) 32039;
            case 32203:
                return (char) 32495;
            case 32210:
                return (char) 32490;
            case 32212:
                return (char) 32497;
            case 32215:
                return (char) 32515;
            case 32216:
                return (char) 32516;
            case 32217:
                return (char) 32514;
            case 32221:
                return (char) 32521;
            case 32222:
                return (char) 32526;
            case 32224:
                return (char) 32532;
            case 32225:
                return (char) 32535;
            case 32227:
                return (char) 32536;
            case 32230:
                return (char) 32524;
            case 32232:
                return (char) 32534;
            case 32233:
                return (char) 32531;
            case 32236:
                return (char) 32517;
            case 32239:
                return (char) 32428;
            case 32241:
                return (char) 32529;
            case 32242:
                return (char) 32520;
            case 32244:
                return (char) 32451;
            case 32246:
                return (char) 32527;
            case 32249:
                return (char) 32519;
            case 32251:
                return (char) 33268;
            case 32252:
                return (char) 32522;
            case 32264:
                return (char) 33830;
            case 32265:
                return (char) 32537;
            case 32266:
                return (char) 32546;
            case 32267:
                return (char) 32530;
            case 32272:
                return (char) 32457;
            case 32273:
                return (char) 32547;
            case 32279:
                return (char) 32542;
            case 32283:
                return (char) 32538;
            case 32285:
                return (char) 32540;
            case 32286:
                return (char) 32543;
            case 32287:
                return (char) 32539;
            case 32291:
                return (char) 21439;
            case 32299:
                return (char) 32541;
            case 32301:
                return (char) 32545;
            case 32302:
                return (char) 32553;
            case 32305:
                return (char) 32437;
            case 32306:
                return (char) 32551;
            case 32308:
            case 32406:
                return (char) 32420;
            case 32309:
                return (char) 32550;
            case 32310:
                return (char) 32119;
            case 32311:
                return (char) 32533;
            case 32313:
                return (char) 32549;
            case 32317:
                return (char) 24635;
            case 32318:
                return (char) 32489;
            case 32325:
                return (char) 32555;
            case 32326:
                return (char) 32554;
            case 32328:
                return (char) 35137;
            case 32338:
                return (char) 32559;
            case 32340:
                return (char) 32455;
            case 32341:
                return (char) 32558;
            case 32346:
                return (char) 32557;
            case 32350:
                return (char) 32469;
            case 32354:
                return (char) 32523;
            case 32361:
                return (char) 32499;
            case 32362:
                return (char) 32472;
            case 32365:
                return (char) 33575;
            case 32366:
            case 38849:
                return (char) 32560;
            case 32367:
                return (char) 32563;
            case 32368:
                return (char) 32562;
            case 32371:
                return (char) 32564;
            case 32377:
                return (char) 32462;
            case 32380:
                return (char) 32487;
            case 32381:
                return (char) 32548;
            case 32382:
                return (char) 32561;
            case 32392:
                return (char) 32556;
            case 32394:
                return (char) 32425;
            case 32396:
                return (char) 32493;
            case 32397:
                return (char) 32047;
            case 32399:
                return (char) 32544;
            case 32403:
                return (char) 32552;
            case 32404:
                return (char) 25165;
            case 32408:
                return (char) 32565;
            case 32412:
                return (char) 32518;
            case 32573:
            case 37474:
                return (char) 38069;
            case 32588:
                return (char) 32578;
            case 32624:
            case 32632:
                return (char) 32602;
            case 32629:
            case 39393:
                return (char) 39554;
            case 32631:
                return (char) 32610;
            case 32645:
                return (char) 32599;
            case 32646:
                return (char) 32628;
            case 32648:
            case 35210:
                return (char) 32641;
            case 32651:
                return (char) 33416;
            case 32677:
                return (char) 32671;
            case 32680:
                return (char) 32673;
            case 32681:
                return (char) 20041;
            case 32722:
                return (char) 20064;
            case 32748:
                return (char) 32730;
            case 32761:
                return (char) 32728;
            case 32812:
                return (char) 32807;
            case 32814:
                return (char) 32802;
            case 32854:
                return (char) 22307;
            case 32862:
                return (char) 38395;
            case 32879:
                return (char) 32852;
            case 32880:
                return (char) 32874;
            case 32882:
                return (char) 22768;
            case 32883:
                return (char) 32824;
            case 32885:
                return (char) 32873;
            case 32886:
                return (char) 32834;
            case 32887:
                return (char) 32844;
            case 32889:
                return (char) 32845;
            case 32893:
                return (char) 21548;
            case 32894:
                return (char) 32843;
            case 32901:
                return (char) 32899;
            case 33029:
                return (char) 32961;
            case 33032:
                return (char) 33033;
            case 33051:
                return (char) 33003;
            case 33067:
                return (char) 33073;
            case 33081:
                return (char) 32960;
            case 33102:
                return (char) 32958;
            case 33110:
                return (char) 33000;
            case 33121:
                return (char) 33078;
            case 33126:
                return (char) 33041;
            case 33131:
                return (char) 32959;
            case 33139:
                return (char) 33050;
            case 33144:
                return (char) 32928;
            case 33153:
                return (char) 32951;
            case 33155:
                return (char) 33149;
            case 33173:
                return (char) 33112;
            case 33178:
                return (char) 32932;
            case 33182:
                return (char) 17373;
            case 33184:
                return (char) 33014;
            case 33193:
                return (char) 33147;
            case 33213:
                return (char) 32966;
            case 33214:
                return (char) 33037;
            case 33215:
                return (char) 33043;
            case 33225:
                return (char) 33080;
            case 33229:
                return (char) 33040;
            case 33231:
                return (char) 33169;
            case 33235:
            case 36115:
                return (char) 36163;
            case 33240:
                return (char) 33098;
            case 33242:
                return (char) 33002;
            case 33248:
                return (char) 33044;
            case 33250:
                return (char) 33244;
            case 33253:
                return (char) 21351;
            case 33256:
                return (char) 20020;
            case 33287:
                return (char) 19982;
            case 33288:
                return (char) 20852;
            case 33289:
                return (char) 20030;
            case 33290:
                return (char) 26087;
            case 33369:
                return (char) 33329;
            case 33380:
                return (char) 33315;
            case 33382:
                return (char) 33328;
            case 33387:
                return (char) 33339;
            case 33393:
                return (char) 33392;
            case 33398:
            case 35924:
                return (char) 33395;
            case 33467:
                return (char) 21005;
            case 33511:
                return (char) 33486;
            case 33586:
                return (char) 20857;
            case 33610:
                return (char) 33606;
            case 33674:
                return (char) 24196;
            case 33686:
                return (char) 33550;
            case 33698:
                return (char) 33626;
            case 33703:
                return (char) 33483;
            case 33775:
                return (char) 21326;
            case 33799:
                return (char) 33484;
            case 33802:
                return (char) 33713;
            case 33836:
                return (char) 19975;
            case 33845:
                return (char) 33716;
            case 33865:
                return (char) 21494;
            case 33874:
                return (char) 33645;
            case 33892:
                return (char) 33646;
            case 33894:
                return (char) 33479;
            case 33911:
                return (char) 33636;
            case 33939:
            case 34036:
                return (char) 33724;
            case 33940:
                return (char) 33715;
            case 33950:
                return (char) 33669;
            case 33980:
                return (char) 33485;
            case 33984:
                return (char) 33642;
            case 33995:
                return (char) 30422;
            case 34023:
                return (char) 33692;
            case 34030:
                return (char) 33714;
            case 34031:
                return (char) 33473;
            case 34045:
                return (char) 33628;
            case 34068:
                return (char) 21340;
            case 34078:
                return (char) 33932;
            case 34083:
                return (char) 33931;
            case 34085:
                return (char) 33905;
            case 34086:
                return (char) 33553;
            case 34093:
                return (char) 33643;
            case 34113:
                return (char) 33640;
            case 34118:
                return (char) 33927;
            case 34126:
                return (char) 33630;
            case 34130:
                return (char) 33644;
            case 34131:
                return (char) 33464;
            case 34133:
                return (char) 33720;
            case 34136:
                return (char) 33627;
            case 34146:
                return (char) 33929;
            case 34153:
                return (char) 33633;
            case 34154:
                return (char) 33436;
            case 34157:
                return (char) 33831;
            case 34167:
                return (char) 34019;
            case 34184:
                return (char) 33631;
            case 34186:
                return (char) 34015;
            case 34188:
                return (char) 33431;
            case 34193:
                return (char) 23004;
            case 34196:
                return (char) 34103;
            case 34207:
                return (char) 33718;
            case 34214:
                return (char) 33616;
            case 34217:
                return (char) 33832;
            case 34234:
                return (char) 33632;
            case 34249:
                return (char) 20511;
            case 34253:
                return (char) 34013;
            case 34254:
                return (char) 33641;
            case 34277:
                return (char) 33647;
            case 34282:
                return (char) 34222;
            case 34285:
                return (char) 17622;
            case 34292:
            case 34314:
                return (char) 34164;
            case 34294:
                return (char) 33480;
            case 34297:
                return (char) 34108;
            case 34298:
                return (char) 34106;
            case 34304:
                return (char) 33818;
            case 34308:
                return (char) 34162;
            case 34310:
                return (char) 33446;
            case 34315:
                return (char) 33529;
            case 34330:
                return (char) 34259;
            case 34334:
                return (char) 34105;
            case 34338:
                return (char) 33551;
            case 34349:
                return (char) 20848;
            case 34362:
                return (char) 34016;
            case 34367:
                return (char) 33821;
            case 34389:
                return (char) 22788;
            case 34395:
                return (char) 34394;
            case 34396:
                return (char) 34383;
            case 34399:
                return (char) 21495;
            case 34407:
                return (char) 20111;
            case 34415:
                return (char) 34412;
            case 34554:
                return (char) 34545;
            case 34555:
                return (char) 34581;
            case 34566:
                return (char) 34476;
            case 34645:
                return (char) 34432;
            case 34655:
                return (char) 29484;
            case 34662:
                return (char) 34430;
            case 34680:
                return (char) 34583;
            case 34692:
                return (char) 34547;
            case 34718:
                return (char) 34434;
            case 34722:
                return (char) 33828;
            case 34747:
                return (char) 34684;
            case 34756:
                return (char) 34544;
            case 34760:
                return (char) 34632;
            case 34766:
                return (char) 34728;
            case 34787:
                return (char) 34414;
            case 34796:
                return (char) 34633;
            case 34799:
                return (char) 34546;
            case 34802:
                return (char) 34411;
            case 34806:
                return (char) 34511;
            case 34811:
                return (char) 34433;
            case 34821:
                return (char) 34631;
            case 34822:
                return (char) 34431;
            case 34829:
                return (char) 34638;
            case 34832:
                return (char) 34548;
            case 34833:
                return (char) 34686;
            case 34836:
                return (char) 34461;
            case 34847:
                return (char) 34593;
            case 34851:
                return (char) 34510;
            case 34856:
                return (char) 34767;
            case 34865:
                return (char) 34506;
            case 34870:
                return (char) 34453;
            case 34875:
                return (char) 34542;
            case 34890:
                return (char) 34065;
            case 34899:
                return (char) 26415;
            case 34907:
                return (char) 21355;
            case 34909:
                return (char) 20914;
            case 34974:
                return (char) 34926;
            case 35023:
            case 35041:
                return (char) 37324;
            case 35036:
                return (char) 34917;
            case 35037:
                return (char) 35013;
            case 35069:
                return (char) 21046;
            case 35122:
                return (char) 35044;
            case 35123:
                return (char) 35042;
            case 35128:
                return (char) 35099;
            case 35131:
                return (char) 20149;
            case 35142:
                return (char) 24158;
            case 35143:
                return (char) 35045;
            case 35158:
                return (char) 34948;
            case 35165:
                return (char) 35043;
            case 35168:
                return (char) 35014;
            case 35172:
                return (char) 35124;
            case 35178:
                return (char) 34972;
            case 35183:
                return (char) 34924;
            case 35186:
                return (char) 34989;
            case 35211:
                return (char) 35265;
            case 35214:
                return (char) 35267;
            case 35215:
                return (char) 35268;
            case 35219:
                return (char) 35269;
            case 35222:
                return (char) 35270;
            case 35224:
                return (char) 35271;
            case 35233:
                return (char) 35275;
            case 35238:
                return (char) 35278;
            case 35239:
            case 35261:
                return (char) 35272;
            case 35242:
                return (char) 20146;
            case 35244:
                return (char) 35274;
            case 35247:
                return (char) 35279;
            case 35250:
                return (char) 35280;
            case 35255:
                return (char) 35281;
            case 35258:
                return (char) 35273;
            case 35263:
                return (char) 35276;
            case 35264:
                return (char) 35266;
            case 35316:
                return (char) 35294;
            case 35318:
                return (char) 35311;
            case 35320:
                return (char) 35302;
            case 35329:
                return (char) 35744;
            case 35330:
                return (char) 35746;
            case 35331:
                return (char) 35747;
            case 35336:
                return (char) 35745;
            case 35338:
                return (char) 35759;
            case 35340:
                return (char) 35751;
            case 35342:
                return (char) 35752;
            case 35344:
                return (char) 35750;
            case 35347:
                return (char) 35757;
            case 35349:
                return (char) 35754;
            case 35350:
                return (char) 35755;
            case 35351:
                return (char) 25176;
            case 35352:
                return (char) 35760;
            case 35355:
                return (char) 35769;
            case 35357:
                return (char) 35766;
            case 35359:
                return (char) 35772;
            case 35362:
                return (char) 18211;
            case 35363:
                return (char) 35776;
            case 35365:
                return (char) 35767;
            case 35369:
                return (char) 35771;
            case 35370:
                return (char) 35775;
            case 35373:
                return (char) 35774;
            case 35377:
                return (char) 35768;
            case 35380:
                return (char) 35785;
            case 35382:
                return (char) 35779;
            case 35386:
                return (char) 35786;
            case 35393:
                return (char) 35778;
            case 35398:
                return (char) 35787;
            case 35406:
                return (char) 35765;
            case 35408:
                return (char) 35784;
            case 35410:
                return (char) 35794;
            case 35412:
                return (char) 35791;
            case 35413:
                return (char) 35780;
            case 35415:
                return (char) 35783;
            case 35416:
                return (char) 35790;
            case 35419:
                return (char) 35781;
            case 35422:
                return (char) 35789;
            case 35424:
                return (char) 21647;
            case 35425:
                return (char) 35817;
            case 35426:
                return (char) 35810;
            case 35427:
                return (char) 35811;
            case 35430:
                return (char) 35797;
            case 35433:
                return (char) 35799;
            case 35435:
                return (char) 35815;
            case 35436:
                return (char) 35807;
            case 35437:
                return (char) 35809;
            case 35438:
                return (char) 35808;
            case 35440:
                return (char) 35800;
            case 35441:
                return (char) 35805;
            case 35442:
                return (char) 35813;
            case 35443:
                return (char) 35814;
            case 35445:
                return (char) 35804;
            case 35452:
                return (char) 35801;
            case 35455:
                return (char) 35798;
            case 35460:
                return (char) 35796;
            case 35461:
                return (char) 35803;
            case 35462:
                return (char) 35795;
            case 35463:
                return (char) 22840;
            case 35469:
                return (char) 35748;
            case 35473:
                return (char) 35827;
            case 35474:
                return (char) 35830;
            case 35477:
                return (char) 35806;
            case 35480:
                return (char) 35825;
            case 35482:
                return (char) 35822;
            case 35486:
                return (char) 35821;
            case 35488:
                return (char) 35802;
            case 35489:
                return (char) 35819;
            case 35491:
                return (char) 35820;
            case 35492:
                return (char) 35823;
            case 35493:
                return (char) 35824;
            case 35494:
                return (char) 35829;
            case 35496:
                return (char) 35826;
            case 35498:
            case 35500:
                return (char) 35828;
            case 35504:
                return (char) 35841;
            case 35506:
                return (char) 35838;
            case 35510:
                return (char) 35847;
            case 35513:
                return (char) 35837;
            case 35516:
                return (char) 35850;
            case 35519:
                return (char) 35843;
            case 35522:
                return (char) 35844;
            case 35524:
                return (char) 35846;
            case 35527:
                return (char) 35848;
            case 35529:
                return (char) 35839;
            case 35531:
                return (char) 35831;
            case 35533:
                return (char) 35812;
            case 35535:
                return (char) 35833;
            case 35537:
                return (char) 35836;
            case 35538:
                return (char) 35845;
            case 35542:
                return (char) 35770;
            case 35543:
                return (char) 35842;
            case 35547:
                return (char) 35840;
            case 35548:
                return (char) 35853;
            case 35549:
                return (char) 35870;
            case 35550:
                return (char) 35869;
            case 35553:
            case 35610:
                return (char) 35877;
            case 35554:
                return (char) 35816;
            case 35556:
                return (char) 35860;
            case 35558:
                return (char) 35867;
            case 35559:
                return (char) 35856;
            case 35563:
                return (char) 35855;
            case 35565:
                return (char) 35861;
            case 35566:
                return (char) 35864;
            case 35569:
                return (char) 35763;
            case 35571:
                return (char) 35865;
            case 35574:
                return (char) 35852;
            case 35575:
                return (char) 35773;
            case 35576:
                return (char) 35832;
            case 35578:
                return (char) 35866;
            case 35580:
                return (char) 35862;
            case 35582:
                return (char) 35834;
            case 35584:
                return (char) 35851;
            case 35585:
                return (char) 35858;
            case 35586:
                return (char) 35859;
            case 35588:
                return (char) 35466;
            case 35589:
                return (char) 35788;
            case 35594:
                return (char) 35854;
            case 35598:
                return (char) 35868;
            case 35600:
                return (char) 35879;
            case 35604:
                return (char) 35857;
            case 35606:
                return (char) 35873;
            case 35607:
                return (char) 35876;
            case 35609:
                return (char) 35878;
            case 35611:
                return (char) 35762;
            case 35613:
                return (char) 35874;
            case 35616:
            case 35617:
                return (char) 35875;
            case 35624:
                return (char) 35871;
            case 35627:
                return (char) 35882;
            case 35628:
                return (char) 35884;
            case 35635:
                return (char) 35764;
            case 35641:
                return (char) 35880;
            case 35646:
                return (char) 35881;
            case 35657:
                return (char) 35777;
            case 35662:
                return (char) 35890;
            case 35663:
                return (char) 35749;
            case 35670:
                return (char) 35886;
            case 35672:
                return (char) 35782;
            case 35673:
                return (char) 35887;
            case 35674:
                return (char) 35885;
            case 35676:
                return (char) 35889;
            case 35691:
                return (char) 35893;
            case 35695:
                return (char) 35793;
            case 35696:
                return (char) 35758;
            case 35700:
                return (char) 35892;
            case 35703:
                return (char) 25252;
            case 35709:
                return (char) 35465;
            case 35710:
                return (char) 35883;
            case 35712:
                return (char) 35835;
            case 35717:
                return (char) 35849;
            case 35722:
                return (char) 21464;
            case 35723:
                return (char) 35423;
            case 35724:
                return (char) 18217;
            case 35726:
                return (char) 38624;
            case 35730:
                return (char) 35863;
            case 35731:
                return (char) 35753;
            case 35733:
                return (char) 35888;
            case 35734:
                return (char) 35894;
            case 35740:
                return (char) 35872;
            case 35742:
                return (char) 35891;
            case 35912:
                return (char) 23682;
            case 35920:
                return (char) 20016;
            case 35948:
                return (char) 29482;
            case 35958:
                return (char) 35950;
            case 35987:
                return (char) 29483;
            case 35997:
                return (char) 36125;
            case 35998:
                return (char) 36126;
            case 36000:
                return (char) 36127;
            case 36001:
                return (char) 36130;
            case 36002:
                return (char) 36129;
            case 36007:
                return (char) 36139;
            case 36008:
                return (char) 36135;
            case 36009:
                return (char) 36137;
            case 36010:
                return (char) 36138;
            case 36011:
                return (char) 36143;
            case 36012:
                return (char) 36131;
            case 36013:
            case 36074:
                return (char) 36136;
            case 36015:
                return (char) 36142;
            case 36016:
                return (char) 36147;
            case 36018:
                return (char) 36160;
            case 36019:
                return (char) 36144;
            case 36020:
                return (char) 36149;
            case 36022:
                return (char) 36140;
            case 36023:
                return (char) 20080;
            case 36024:
                return (char) 36151;
            case 36026:
                return (char) 36150;
            case 36027:
                return (char) 36153;
            case 36028:
                return (char) 36148;
            case 36029:
                return (char) 36155;
            case 36031:
                return (char) 36152;
            case 36032:
                return (char) 36154;
            case 36033:
                return (char) 36146;
            case 36034:
                return (char) 36162;
            case 36035:
                return (char) 36161;
            case 36036:
                return (char) 36159;
            case 36037:
                return (char) 36165;
            case 36039:
                return (char) 36164;
            case 36040:
                return (char) 36158;
            case 36042:
                return (char) 36156;
            case 36049:
                return (char) 36168;
            case 36050:
                return (char) 36170;
            case 36051:
                return (char) 23486;
            case 36053:
                return (char) 36167;
            case 36057:
                return (char) 36178;
            case 36058:
                return (char) 36169;
            case 36060:
                return (char) 36176;
            case 36062:
                return (char) 36175;
            case 36064:
                return (char) 36180;
            case 36065:
                return (char) 36179;
            case 36066:
                return (char) 36132;
            case 36067:
                return (char) 21334;
            case 36068:
                return (char) 36145;
            case 36070:
                return (char) 36171;
            case 36071:
                return (char) 36181;
            case 36075:
            case 40782:
                return (char) 36173;
            case 36076:
                return (char) 36134;
            case 36077:
                return (char) 36172;
            case 36084:
                return (char) 36182;
            case 36085:
                return (char) 36183;
            case 36090:
                return (char) 36186;
            case 36091:
                return (char) 36185;
            case 36092:
                return (char) 36141;
            case 36093:
                return (char) 36187;
            case 36094:
                return (char) 36188;
            case 36100:
                return (char) 36157;
            case 36101:
                return (char) 36184;
            case 36104:
                return (char) 36192;
            case 36106:
                return (char) 36190;
            case 36107:
            case 36119:
                return (char) 36189;
            case 36109:
                return (char) 36193;
            case 36111:
                return (char) 36194;
            case 36112:
                return (char) 36166;
            case 36118:
                return (char) 36174;
            case 36123:
                return (char) 36195;
            case 36124:
            case 39634:
                return (char) 33039;
            case 36204:
                return (char) 36202;
            case 36245:
                return (char) 36214;
            case 36249:
                return (char) 36213;
            case 36264:
                return (char) 36235;
            case 36274:
                return (char) 36273;
            case 36321:
                return (char) 36857;
            case 36368:
                return (char) 36341;
            case 36404:
                return (char) 36362;
            case 36428:
                return (char) 36292;
            case 36437:
                return (char) 36344;
            case 36448:
                return (char) 36310;
            case 36451:
                return (char) 36434;
            case 36452:
                return (char) 36394;
            case 36474:
                return (char) 36343;
            case 36489:
                return (char) 36280;
            case 36490:
                return (char) 36364;
            case 36491:
                return (char) 36347;
            case 36493:
                return (char) 36291;
            case 36497:
                return (char) 36399;
            case 36498:
                return (char) 36318;
            case 36499:
                return (char) 36396;
            case 36501:
                return (char) 36464;
            case 36506:
                return (char) 36345;
            case 36513:
                return (char) 36433;
            case 36517:
                return (char) 36479;
            case 36518:
                return (char) 36508;
            case 36522:
                return (char) 36495;
            case 36544:
                return (char) 36527;
            case 36554:
                return (char) 36710;
            case 36555:
                return (char) 36711;
            case 36556:
                return (char) 36712;
            case 36557:
                return (char) 20891;
            case 36562:
                return (char) 36713;
            case 36564:
                return (char) 36715;
            case 36571:
                return (char) 36717;
            case 36575:
                return (char) 36719;
            case 36580:
                return (char) 36727;
            case 36587:
                return (char) 36728;
            case 36594:
                return (char) 36721;
            case 36600:
                return (char) 36724;
            case 36601:
                return (char) 36725;
            case 36602:
                return (char) 36730;
            case 36603:
                return (char) 36722;
            case 36604:
                return (char) 36726;
            case 36606:
                return (char) 36732;
            case 36611:
                return (char) 36739;
            case 36613:
                return (char) 36738;
            case 36615:
                return (char) 36737;
            case 36617:
                return (char) 36733;
            case 36618:
                return (char) 36734;
            case 36626:
                return (char) 36740;
            case 36628:
                return (char) 36741;
            case 36629:
                return (char) 36731;
            case 36635:
                return (char) 36742;
            case 36636:
                return (char) 36750;
            case 36637:
                return (char) 36745;
            case 36638:
                return (char) 36747;
            case 36639:
                return (char) 36749;
            case 36645:
                return (char) 36746;
            case 36646:
                return (char) 36743;
            case 36649:
                return (char) 36744;
            case 36650:
                return (char) 36718;
            case 36655:
                return (char) 36753;
            case 36659:
                return (char) 36751;
            case 36664:
                return (char) 36755;
            case 36667:
                return (char) 36752;
            case 36670:
                return (char) 36759;
            case 36671:
                return (char) 33286;
            case 36674:
                return (char) 27586;
            case 36676:
                return (char) 36758;
            case 36677:
                return (char) 36757;
            case 36678:
                return (char) 36760;
            case 36681:
                return (char) 36716;
            case 36685:
                return (char) 36761;
            case 36686:
                return (char) 36735;
            case 36692:
                return (char) 36762;
            case 36703:
                return (char) 36720;
            case 36705:
                return (char) 36756;
            case 36706:
                return (char) 36729;
            case 36708:
                return (char) 36723;
            case 36774:
                return (char) 21150;
            case 36781:
                return (char) 36766;
            case 36782:
                return (char) 36779;
            case 36783:
                return (char) 36777;
            case 36786:
                return (char) 20892;
            case 36852:
                return (char) 22238;
            case 36885:
                return (char) 36851;
            case 36889:
                return (char) 36825;
            case 36899:
                return (char) 36830;
            case 36914:
                return (char) 36827;
            case 36939:
                return (char) 36816;
            case 36942:
                return (char) 36807;
            case 36948:
                return (char) 36798;
            case 36949:
                return (char) 36829;
            case 36953:
                return (char) 36965;
            case 36956:
                return (char) 36874;
            case 36957:
                return (char) 27795;
            case 36958:
                return (char) 36882;
            case 36960:
                return (char) 36828;
            case 36969:
                return (char) 36866;
            case 36978:
                return (char) 36831;
            case 36983:
                return (char) 36801;
            case 36984:
                return (char) 36873;
            case 36986:
                return (char) 36951;
            case 36988:
                return (char) 36797;
            case 36993:
                return (char) 36808;
            case 36996:
                return (char) 36824;
            case 36999:
                return (char) 36841;
            case 37002:
                return (char) 36793;
            case 37007:
                return (char) 36923;
            case 37008:
                return (char) 36902;
            case 37087:
                return (char) 37071;
            case 37092:
                return (char) 37060;
            case 37109:
                return (char) 37038;
            case 37126:
                return (char) 37075;
            case 37129:
                return (char) 20065;
            case 37138:
                return (char) 37049;
            case 37140:
                return (char) 37036;
            case 37142:
                return (char) 37095;
            case 37159:
                return (char) 37011;
            case 37165:
                return (char) 37073;
            case 37168:
                return (char) 37051;
            case 37170:
                return (char) 37112;
            case 37172:
                return (char) 37050;
            case 37174:
                return (char) 37072;
            case 37178:
                return (char) 37021;
            case 37192:
                return (char) 37094;
            case 37251:
                return (char) 33100;
            case 37270:
            case 37278:
                return (char) 37213;
            case 37276:
                return (char) 19985;
            case 37284:
            case 37292:
                return (char) 37233;
            case 37291:
                return (char) 21307;
            case 37295:
                return (char) 37232;
            case 37312:
                return (char) 37247;
            case 37313:
                return (char) 34885;
            case 37315:
                return (char) 37246;
            case 37317:
                return (char) 37245;
            case 37323:
                return (char) 37322;
            case 37331:
                return (char) 38022;
            case 37332:
                return (char) 38023;
            case 37333:
                return (char) 38028;
            case 37335:
                return (char) 38026;
            case 37336:
                return (char) 38025;
            case 37337:
                return (char) 38027;
            case 37341:
                return (char) 38024;
            case 37347:
                return (char) 38035;
            case 37348:
                return (char) 38032;
            case 37351:
                return (char) 38031;
            case 37353:
                return (char) 38034;
            case 37365:
                return (char) 38039;
            case 37367:
                return (char) 38029;
            case 37369:
                return (char) 38037;
            case 37370:
                return (char) 38030;
            case 37374:
                return (char) 18810;
            case 37376:
                return (char) 38063;
            case 37377:
                return (char) 38059;
            case 37379:
                return (char) 38040;
            case 37380:
                return (char) 38061;
            case 37384:
                return (char) 38042;
            case 37385:
                return (char) 38048;
            case 37389:
                return (char) 38045;
            case 37390:
            case 37476:
                return (char) 38057;
            case 37392:
                return (char) 38052;
            case 37393:
                return (char) 38051;
            case 37396:
                return (char) 38046;
            case 37397:
                return (char) 38062;
            case 37406:
                return (char) 38055;
            case 37411:
                return (char) 38041;
            case 37413:
                return (char) 38060;
            case 37414:
                return (char) 38043;
            case 37415:
                return (char) 38058;
            case 37422:
                return (char) 38092;
            case 37424:
                return (char) 38088;
            case 37427:
                return (char) 38070;
            case 37428:
                return (char) 38083;
            case 37431:
                return (char) 38068;
            case 37432:
                return (char) 38073;
            case 37433:
                return (char) 38093;
            case 37434:
                return (char) 38064;
            case 37437:
                return (char) 38072;
            case 37438:
                return (char) 38080;
            case 37439:
                return (char) 38079;
            case 37440:
                return (char) 38078;
            case 37448:
                return (char) 38090;
            case 37449:
                return (char) 38089;
            case 37453:
                return (char) 38091;
            case 37457:
                return (char) 38082;
            case 37461:
                return (char) 38071;
            case 37463:
                return (char) 38067;
            case 37466:
                return (char) 38086;
            case 37467:
                return (char) 38085;
            case 37470:
                return (char) 38074;
            case 37478:
                return (char) 38066;
            case 37484:
                return (char) 38076;
            case 37485:
                return (char) 38077;
            case 37490:
            case 37926:
                return (char) 38158;
            case 37494:
                return (char) 38095;
            case 37496:
                return (char) 38128;
            case 37498:
                return (char) 38098;
            case 37499:
                return (char) 38124;
            case 37503:
                return (char) 38122;
            case 37504:
                return (char) 38134;
            case 37507:
                return (char) 38131;
            case 37509:
                return (char) 38108;
            case 37521:
                return (char) 38115;
            case 37523:
                return (char) 38120;
            case 37526:
                return (char) 38114;
            case 37528:
                return (char) 38125;
            case 37530:
                return (char) 38123;
            case 37532:
                return (char) 34900;
            case 37536:
                return (char) 38097;
            case 37539:
                return (char) 38135;
            case 37541:
                return (char) 38129;
            case 37542:
                return (char) 38111;
            case 37544:
                return (char) 38133;
            case 37545:
                return (char) 38117;
            case 37546:
                return (char) 38101;
            case 37547:
                return (char) 38127;
            case 37548:
                return (char) 38096;
            case 37553:
                return (char) 38110;
            case 37555:
            case 37613:
                return (char) 38160;
            case 37559:
                return (char) 38144;
            case 37561:
            case 37885:
                return (char) 38152;
            case 37563:
                return (char) 38161;
            case 37564:
                return (char) 38153;
            case 37569:
                return (char) 38109;
            case 37570:
            case 37767:
                return (char) 38213;
            case 37571:
                return (char) 38162;
            case 37573:
                return (char) 38156;
            case 37575:
                return (char) 38049;
            case 37580:
                return (char) 38116;
            case 37583:
                return (char) 38103;
            case 37586:
                return (char) 38155;
            case 37597:
                return (char) 38154;
            case 37599:
                return (char) 38163;
            case 37603:
                return (char) 38104;
            case 37604:
                return (char) 38148;
            case 37605:
                return (char) 38147;
            case 37606:
                return (char) 38164;
            case 37608:
                return (char) 38151;
            case 37609:
                return (char) 38099;
            case 37610:
                return (char) 38138;
            case 37614:
                return (char) 38102;
            case 37615:
                return (char) 38150;
            case 37616:
                return (char) 38146;
            case 37617:
                return (char) 38141;
            case 37622:
                return (char) 38157;
            case 37624:
                return (char) 38191;
            case 37628:
                return (char) 38050;
            case 37633:
                return (char) 38174;
            case 37636:
            case 37682:
                return (char) 24405;
            case 37638:
                return (char) 38166;
            case 37639:
                return (char) 38187;
            case 37640:
                return (char) 38185;
            case 37648:
                return (char) 38181;
            case 37650:
                return (char) 38165;
            case 37653:
                return (char) 38175;
            case 37656:
                return (char) 38180;
            case 37657:
                return (char) 38193;
            case 37658:
                return (char) 38126;
            case 37659:
                return (char) 38171;
            case 37663:
                return (char) 38188;
            case 37664:
                return (char) 38189;
            case 37666:
                return (char) 38065;
            case 37670:
                return (char) 38182;
            case 37672:
                return (char) 38170;
            case 37675:
                return (char) 38177;
            case 37678:
                return (char) 38178;
            case 37679:
                return (char) 38169;
            case 37683:
                return (char) 38192;
            case 37686:
                return (char) 34920;
            case 37688:
                return (char) 38140;
            case 37692:
            case 37823:
                return (char) 38222;
            case 37696:
                return (char) 38173;
            case 37697:
                return (char) 38184;
            case 37699:
                return (char) 38186;
            case 37702:
                return (char) 38036;
            case 37703:
                return (char) 38196;
            case 37707:
                return (char) 38149;
            case 37709:
                return (char) 38208;
            case 37716:
                return (char) 38199;
            case 37720:
                return (char) 38113;
            case 37722:
                return (char) 38038;
            case 37723:
                return (char) 38203;
            case 37732:
                return (char) 38200;
            case 37733:
                return (char) 38194;
            case 37737:
                return (char) 38168;
            case 37740:
                return (char) 38201;
            case 37744:
                return (char) 38206;
            case 37749:
                return (char) 38190;
            case 37750:
                return (char) 38198;
            case 37754:
                return (char) 38167;
            case 37758:
                return (char) 38202;
            case 37762:
                return (char) 38209;
            case 37764:
                return (char) 38207;
            case 37770:
                return (char) 38225;
            case 37782:
                return (char) 38145;
            case 37784:
                return (char) 38217;
            case 37793:
                return (char) 38211;
            case 37794:
                return (char) 38056;
            case 37795:
                return (char) 34021;
            case 37798:
                return (char) 38223;
            case 37799:
                return (char) 38112;
            case 37801:
                return (char) 38121;
            case 37802:
                return (char) 38204;
            case 37804:
                return (char) 38224;
            case 37806:
                return (char) 38215;
            case 37808:
                return (char) 38226;
            case 37811:
                return (char) 38221;
            case 37813:
                return (char) 38227;
            case 37816:
            case 37931:
                return (char) 38220;
            case 37827:
                return (char) 38238;
            case 37831:
                return (char) 38239;
            case 37832:
                return (char) 38142;
            case 37836:
                return (char) 38214;
            case 37837:
                return (char) 38233;
            case 37841:
                return (char) 38237;
            case 37847:
                return (char) 38143;
            case 37848:
                return (char) 38197;
            case 37852:
                return (char) 38231;
            case 37853:
                return (char) 38232;
            case 37854:
                return (char) 38235;
            case 37855:
                return (char) 38130;
            case 37857:
                return (char) 38236;
            case 37858:
                return (char) 38230;
            case 37860:
                return (char) 38210;
            case 37864:
                return (char) 37694;
            case 37872:
                return (char) 38234;
            case 37877:
                return (char) 38119;
            case 37879:
                return (char) 38244;
            case 37881:
                return (char) 38250;
            case 37882:
                return (char) 18813;
            case 37891:
                return (char) 38105;
            case 37899:
                return (char) 38132;
            case 37904:
                return (char) 38243;
            case 37906:
                return (char) 38137;
            case 37907:
                return (char) 38246;
            case 37908:
                return (char) 38241;
            case 37912:
                return (char) 38047;
            case 37913:
                return (char) 38251;
            case 37917:
                return (char) 38242;
            case 37920:
                return (char) 38248;
            case 37925:
                return (char) 18821;
            case 37927:
                return (char) 38159;
            case 37928:
                return (char) 38212;
            case 37934:
                return (char) 38256;
            case 37935:
                return (char) 18819;
            case 37938:
                return (char) 38255;
            case 37939:
                return (char) 38253;
            case 37941:
                return (char) 38081;
            case 37942:
                return (char) 38254;
            case 37944:
                return (char) 38094;
            case 37946:
                return (char) 38107;
            case 37951:
                return (char) 38257;
            case 37956:
                return (char) 38136;
            case 37962:
                return (char) 38252;
            case 37964:
                return (char) 38228;
            case 37970:
                return (char) 37492;
            case 37972:
                return (char) 38258;
            case 37973:
                return (char) 38183;
            case 37982:
                return (char) 38260;
            case 37984:
                return (char) 38084;
            case 37987:
                return (char) 38259;
            case 37989:
                return (char) 38245;
            case 37997:
                return (char) 38247;
            case 38000:
                return (char) 38053;
            case 38002:
                return (char) 38262;
            case 38007:
                return (char) 38218;
            case 38009:
                return (char) 38249;
            case 38012:
                return (char) 38179;
            case 38013:
                return (char) 38075;
            case 38014:
                return (char) 37550;
            case 38015:
                return (char) 20991;
            case 38017:
                return (char) 18822;
            case 38018:
                return (char) 38219;
            case 38239:
                return (char) 30905;
            case 38263:
                return (char) 38271;
            case 38272:
                return (char) 38376;
            case 38274:
                return (char) 38377;
            case 38275:
                return (char) 38378;
            case 38278:
                return (char) 38379;
            case 38281:
                return (char) 38381;
            case 38283:
                return (char) 24320;
            case 38284:
                return (char) 38390;
            case 38286:
                return (char) 38387;
            case 38287:
                return (char) 38384;
            case 38289:
                return (char) 38386;
            case 38291:
                return (char) 38388;
            case 38292:
                return (char) 38389;
            case 38296:
                return (char) 38392;
            case 38297:
            case 39719:
                return (char) 38393;
            case 38305:
                return (char) 38402;
            case 38307:
                return (char) 38401;
            case 38308:
                return (char) 21512;
            case 38309:
                return (char) 38400;
            case 38312:
                return (char) 38394;
            case 38313:
                return (char) 38397;
            case 38315:
                return (char) 38403;
            case 38316:
                return (char) 38406;
            case 38317:
                return (char) 38398;
            case 38321:
            case 38322:
                return (char) 38405;
            case 38326:
                return (char) 38410;
            case 38329:
                return (char) 38409;
            case 38331:
                return (char) 38414;
            case 38332:
                return (char) 38415;
            case 38333:
                return (char) 38413;
            case 38334:
                return (char) 38408;
            case 38335:
                return (char) 38412;
            case 38339:
                return (char) 38418;
            case 38342:
                return (char) 26495;
            case 38344:
                return (char) 38385;
            case 38346:
                return (char) 38420;
            case 38347:
                return (char) 38421;
            case 38348:
                return (char) 38417;
            case 38352:
                return (char) 38423;
            case 38355:
                return (char) 38399;
            case 38356:
                return (char) 38422;
            case 38357:
                return (char) 38425;
            case 38358:
                return (char) 38383;
            case 38364:
                return (char) 20851;
            case 38366:
                return (char) 38426;
            case 38369:
                return (char) 38416;
            case 38370:
                return (char) 36767;
            case 38373:
                return (char) 38396;
            case 38442:
                return (char) 22338;
            case 38488:
                return (char) 38473;
            case 38493:
                return (char) 38485;
            case 38499:
                return (char) 38453;
            case 38512:
                return (char) 38452;
            case 38515:
                return (char) 38472;
            case 38520:
                return (char) 38470;
            case 38525:
                return (char) 38451;
            case 38537:
                return (char) 38503;
            case 38538:
                return (char) 38431;
            case 38542:
                return (char) 38454;
            case 38549:
                return (char) 38504;
            case 38555:
                return (char) 38469;
            case 38568:
                return (char) 38543;
            case 38570:
                return (char) 38505;
            case 38577:
                return (char) 38544;
            case 38580:
                return (char) 38471;
            case 38583:
            case 38584:
                return (char) 38582;
            case 38603:
                return (char) 38589;
            case 38614:
                return (char) 34429;
            case 38617:
                return (char) 21452;
            case 38619:
                return (char) 38607;
            case 38620:
                return (char) 26434;
            case 38622:
            case 40388:
                return (char) 40481;
            case 38626:
                return (char) 31163;
            case 38627:
                return (char) 38590;
            case 38642:
                return (char) 20113;
            case 38651:
                return (char) 30005;
            case 38695:
                return (char) 38654;
            case 38717:
                return (char) 38657;
            case 38722:
                return (char) 38643;
            case 38724:
                return (char) 38701;
            case 38726:
                return (char) 21447;
            case 38728:
                return (char) 28789;
            case 38729:
                return (char) 21446;
            case 38746:
                return (char) 38739;
            case 38748:
                return (char) 38745;
            case 38758:
                return (char) 33148;
            case 38760:
                return (char) 38757;
            case 38799:
                return (char) 24041;
            case 38822:
                return (char) 31179;
            case 38845:
                return (char) 38802;
            case 38851:
                return (char) 38801;
            case 38854:
                return (char) 21315;
            case 38857:
                return (char) 38831;
            case 38859:
                return (char) 38886;
            case 38860:
                return (char) 38887;
            case 38861:
                return (char) 38888;
            case 38867:
                return (char) 38889;
            case 38873:
                return (char) 38890;
            case 38876:
                return (char) 38892;
            case 38878:
                return (char) 38891;
            case 38907:
                return (char) 38901;
            case 38911:
                return (char) 21709;
            case 38913:
                return (char) 39029;
            case 38914:
                return (char) 39030;
            case 38915:
                return (char) 39031;
            case 38917:
                return (char) 39033;
            case 38918:
                return (char) 39034;
            case 38919:
                return (char) 39032;
            case 38920:
            case 39706:
                return (char) 39035;
            case 38922:
                return (char) 39036;
            case 38924:
                return (char) 39042;
            case 38926:
                return (char) 39040;
            case 38927:
                return (char) 39043;
            case 38928:
                return (char) 39044;
            case 38929:
                return (char) 39037;
            case 38930:
                return (char) 39041;
            case 38931:
                return (char) 39039;
            case 38935:
                return (char) 39047;
            case 38936:
                return (char) 39046;
            case 38940:
                return (char) 39052;
            case 38945:
                return (char) 39049;
            case 38948:
                return (char) 39056;
            case 38950:
                return (char) 39055;
            case 38957:
                return (char) 22836;
            case 38960:
                return (char) 39050;
            case 38962:
                return (char) 39051;
            case 38967:
                return (char) 39060;
            case 38968:
                return (char) 39048;
            case 38969:
            case 38973:
                return (char) 39059;
            case 38971:
                return (char) 39057;
            case 38982:
                return (char) 39063;
            case 38988:
                return (char) 39064;
            case 38989:
                return (char) 39069;
            case 38990:
                return (char) 39066;
            case 38991:
            case 38996:
                return (char) 39068;
            case 38994:
                return (char) 39065;
            case 38995:
                return (char) 39067;
            case 39000:
                return (char) 24895;
            case 39001:
                return (char) 39073;
            case 39003:
                return (char) 39072;
            case 39006:
                return (char) 31867;
            case 39010:
                return (char) 39071;
            case 39013:
                return (char) 39074;
            case 39015:
                return (char) 39038;
            case 39019:
                return (char) 39076;
            case 39020:
                return (char) 39077;
            case 39023:
                return (char) 26174;
            case 39024:
                return (char) 39078;
            case 39025:
                return (char) 39045;
            case 39027:
                return (char) 39070;
            case 39028:
                return (char) 39079;
            case 39080:
                return (char) 39118;
            case 39086:
                return (char) 39121;
            case 39087:
                return (char) 39122;
            case 39091:
                return (char) 21038;
            case 39094:
                return (char) 39123;
            case 39096:
                return (char) 39124;
            case 39100:
                return (char) 39125;
            case 39104:
                return (char) 39127;
            case 39108:
                return (char) 39128;
            case 39110:
                return (char) 39129;
            case 39112:
                return (char) 39130;
            case 39131:
                return (char) 39134;
            case 39141:
                return (char) 39270;
            case 39145:
                return (char) 39272;
            case 39146:
                return (char) 39274;
            case 39147:
                return (char) 39275;
            case 39149:
                return (char) 39276;
            case 39151:
                return (char) 39277;
            case 39154:
                return (char) 39278;
            case 39156:
                return (char) 39284;
            case 39164:
                return (char) 39282;
            case 39165:
                return (char) 39281;
            case 39166:
                return (char) 39280;
            case 39167:
                return (char) 39283;
            case 39171:
                return (char) 39290;
            case 39172:
                return (char) 39288;
            case 39173:
            case 39200:
                return (char) 39292;
            case 39177:
                return (char) 39287;
            case 39178:
                return (char) 20859;
            case 39180:
                return (char) 39285;
            case 39182:
                return (char) 39289;
            case 39183:
                return (char) 39291;
            case 39185:
                return (char) 39293;
            case 39186:
                return (char) 39297;
            case 39187:
                return (char) 39295;
            case 39192:
                return (char) 20313;
            case 39194:
                return (char) 32948;
            case 39195:
                return (char) 39300;
            case 39196:
                return (char) 39299;
            case 39198:
                return (char) 39279;
            case 39201:
                return (char) 39301;
            case 39208:
                return (char) 39302;
            case 39217:
                return (char) 31943;
            case 39219:
                return (char) 39271;
            case 39222:
                return (char) 39305;
            case 39223:
                return (char) 39303;
            case 39226:
                return (char) 39310;
            case 39228:
                return (char) 39273;
            case 39230:
                return (char) 39311;
            case 39231:
                return (char) 39306;
            case 39235:
                return (char) 39309;
            case 39237:
                return (char) 39314;
            case 39240:
                return (char) 39312;
            case 39241:
                return (char) 39313;
            case 39242:
                return (char) 39315;
            case 39243:
                return (char) 39304;
            case 39244:
                return (char) 39316;
            case 39249:
                return (char) 39269;
            case 39250:
                return (char) 39286;
            case 39255:
                return (char) 39144;
            case 39260:
                return (char) 39181;
            case 39262:
                return (char) 39307;
            case 39263:
            case 39266:
                return (char) 39317;
            case 39340:
                return (char) 39532;
            case 39341:
                return (char) 39533;
            case 39342:
                return (char) 20911;
            case 39345:
                return (char) 39534;
            case 39347:
                return (char) 39536;
            case 39348:
                return (char) 39535;
            case 39361:
                return (char) 39539;
            case 39376:
                return (char) 39547;
            case 39377:
                return (char) 39549;
            case 39378:
                return (char) 39545;
            case 39380:
                return (char) 39541;
            case 39381:
                return (char) 39550;
            case 39384:
                return (char) 39552;
            case 39385:
                return (char) 39544;
            case 39387:
                return (char) 39542;
            case 39389:
                return (char) 39548;
            case 39391:
                return (char) 39543;
            case 39394:
                return (char) 39560;
            case 39405:
                return (char) 39559;
            case 39409:
                return (char) 39558;
            case 39416:
                return (char) 39566;
            case 39423:
                return (char) 39567;
            case 39425:
                return (char) 39563;
            case 39429:
                return (char) 39571;
            case 39437:
                return (char) 39570;
            case 39438:
                return (char) 39569;
            case 39439:
                return (char) 39568;
            case 39446:
                return (char) 39579;
            case 39449:
                return (char) 39575;
            case 39467:
                return (char) 39582;
            case 39469:
                return (char) 39576;
            case 39470:
                return (char) 39581;
            case 39472:
                return (char) 33150;
            case 39478:
                return (char) 39546;
            case 39479:
                return (char) 39578;
            case 39480:
                return (char) 39583;
            case 39486:
                return (char) 39585;
            case 39488:
                return (char) 34022;
            case 39489:
                return (char) 39580;
            case 39490:
                return (char) 39574;
            case 39491:
                return (char) 39584;
            case 39492:
                return (char) 39586;
            case 39493:
                return (char) 39537;
            case 39498:
                return (char) 39557;
            case 39501:
                return (char) 39553;
            case 39503:
                return (char) 39587;
            case 39509:
                return (char) 39556;
            case 39511:
                return (char) 39564;
            case 39514:
                return (char) 24778;
            case 39515:
                return (char) 39551;
            case 39519:
                return (char) 39588;
            case 39522:
                return (char) 39540;
            case 39524:
                return (char) 39591;
            case 39525:
                return (char) 39589;
            case 39530:
                return (char) 39562;
            case 39599:
                return (char) 32942;
            case 39631:
                return (char) 39621;
            case 39636:
                return (char) 20307;
            case 39637:
                return (char) 39628;
            case 39638:
                return (char) 39627;
            case 39686:
                return (char) 26494;
            case 39693:
                return (char) 32993;
            case 39714:
                return (char) 39699;
            case 39717:
                return (char) 26007;
            case 39721:
                return (char) 38411;
            case 39726:
                return (char) 38404;
            case 39729:
                return (char) 37057;
            case 39758:
                return (char) 39753;
            case 39768:
                return (char) 39751;
            case 39770:
                return (char) 40060;
            case 39771:
                return (char) 40061;
            case 39791:
                return (char) 40065;
            case 39796:
                return (char) 40066;
            case 39799:
                return (char) 40063;
            case 39809:
                return (char) 40069;
            case 39811:
                return (char) 40070;
            case 39821:
                return (char) 40079;
            case 39824:
                return (char) 40080;
            case 39825:
                return (char) 40077;
            case 39826:
                return (char) 40075;
            case 39827:
                return (char) 40074;
            case 39834:
                return (char) 40082;
            case 39838:
                return (char) 40085;
            case 39843:
                return (char) 19615;
            case 39846:
                return (char) 40086;
            case 39850:
                return (char) 40084;
            case 39851:
                return (char) 40091;
            case 39853:
                return (char) 40081;
            case 39854:
                return (char) 40092;
            case 39866:
                return (char) 40093;
            case 39872:
                return (char) 40103;
            case 39873:
                return (char) 40096;
            case 39879:
                return (char) 40105;
            case 39881:
                return (char) 40100;
            case 39882:
                return (char) 40104;
            case 39892:
                return (char) 40123;
            case 39894:
                return (char) 40109;
            case 39895:
                return (char) 40094;
            case 39899:
                return (char) 40119;
            case 39901:
                return (char) 40116;
            case 39905:
                return (char) 40113;
            case 39906:
                return (char) 40117;
            case 39908:
                return (char) 40114;
            case 39911:
                return (char) 40115;
            case 39912:
                return (char) 40120;
            case 39914:
                return (char) 40110;
            case 39915:
                return (char) 40112;
            case 39920:
                return (char) 40071;
            case 39924:
                return (char) 40122;
            case 39933:
                return (char) 40107;
            case 39935:
                return (char) 40138;
            case 39938:
                return (char) 40087;
            case 39942:
                return (char) 19616;
            case 39944:
                return (char) 40125;
            case 39945:
                return (char) 40135;
            case 39948:
                return (char) 19617;
            case 39949:
                return (char) 40133;
            case 39952:
            case 40055:
                return (char) 40132;
            case 39954:
                return (char) 40134;
            case 39955:
                return (char) 40131;
            case 39963:
                return (char) 40129;
            case 39964:
                return (char) 40146;
            case 39967:
                return (char) 40145;
            case 39968:
                return (char) 40139;
            case 39971:
                return (char) 40101;
            case 39973:
                return (char) 40143;
            case 39975:
                return (char) 19618;
            case 39976:
                return (char) 40142;
            case 39977:
                return (char) 40144;
            case 39981:
                return (char) 40141;
            case 39985:
                return (char) 40098;
            case 39986:
            case 40711:
                return (char) 40140;
            case 39987:
                return (char) 40147;
            case 39989:
                return (char) 40152;
            case 39991:
                return (char) 40102;
            case 39993:
                return (char) 40099;
            case 39995:
                return (char) 40151;
            case 39996:
                return (char) 40155;
            case 39998:
                return (char) 40148;
            case 40005:
                return (char) 40153;
            case 40008:
                return (char) 40149;
            case 40009:
                return (char) 40150;
            case 40018:
                return (char) 40159;
            case 40020:
                return (char) 40157;
            case 40022:
                return (char) 40156;
            case 40023:
                return (char) 40158;
            case 40024:
                return (char) 40095;
            case 40029:
                return (char) 40124;
            case 40031:
                return (char) 40078;
            case 40032:
                return (char) 40089;
            case 40035:
                return (char) 40163;
            case 40039:
                return (char) 40162;
            case 40040:
                return (char) 40127;
            case 40045:
                return (char) 40090;
            case 40056:
                return (char) 40072;
            case 40058:
                return (char) 40097;
            case 40165:
                return (char) 40479;
            case 40167:
            case 40172:
                return (char) 20971;
            case 40169:
                return (char) 40480;
            case 40179:
                return (char) 20964;
            case 40180:
                return (char) 40483;
            case 40182:
                return (char) 40482;
            case 40190:
                return (char) 19731;
            case 40198:
                return (char) 40489;
            case 40199:
                return (char) 40488;
            case 40201:
                return (char) 40486;
            case 40210:
                return (char) 40496;
            case 40213:
                return (char) 40501;
            case 40219:
                return (char) 40499;
            case 40221:
                return (char) 40498;
            case 40222:
                return (char) 40494;
            case 40223:
                return (char) 40497;
            case 40227:
                return (char) 40490;
            case 40230:
                return (char) 40495;
            case 40232:
                return (char) 40493;
            case 40239:
                return (char) 40504;
            case 40240:
                return (char) 40505;
            case 40244:
                return (char) 40507;
            case 40247:
                return (char) 19733;
            case 40251:
                return (char) 40511;
            case 40255:
                return (char) 40509;
            case 40257:
                return (char) 19732;
            case 40258:
                return (char) 40506;
            case 40259:
                return (char) 40508;
            case 40265:
            case 40478:
                return (char) 40510;
            case 40273:
                return (char) 40515;
            case 40274:
                return (char) 40518;
            case 40275:
                return (char) 40513;
            case 40284:
                return (char) 40520;
            case 40285:
                return (char) 40517;
            case 40288:
                return (char) 40516;
            case 40289:
                return (char) 40521;
            case 40298:
                return (char) 40524;
            case 40300:
                return (char) 40527;
            case 40302:
                return (char) 40528;
            case 40303:
                return (char) 40526;
            case 40306:
                return (char) 40522;
            case 40324:
                return (char) 19734;
            case 40327:
                return (char) 40491;
            case 40329:
                return (char) 40529;
            case 40330:
                return (char) 40530;
            case 40339:
                return (char) 40523;
            case 40342:
                return (char) 40537;
            case 40344:
                return (char) 40533;
            case 40346:
                return (char) 40535;
            case 40353:
                return (char) 40534;
            case 40357:
                return (char) 40539;
            case 40361:
                return (char) 40540;
            case 40362:
                return (char) 19735;
            case 40364:
                return (char) 40487;
            case 40367:
                return (char) 33722;
            case 40372:
                return (char) 40548;
            case 40378:
                return (char) 40545;
            case 40379:
                return (char) 40536;
            case 40380:
                return (char) 40547;
            case 40383:
            case 40384:
                return (char) 40538;
            case 40386:
                return (char) 40542;
            case 40393:
                return (char) 19736;
            case 40403:
                return (char) 40551;
            case 40406:
                return (char) 40549;
            case 40407:
                return (char) 40485;
            case 40409:
                return (char) 40503;
            case 40410:
                return (char) 40552;
            case 40421:
                return (char) 40502;
            case 40422:
                return (char) 40554;
            case 40431:
                return (char) 40553;
            case 40434:
                return (char) 40555;
            case 40435:
                return (char) 40519;
            case 40440:
                return (char) 40556;
            case 40441:
                return (char) 40560;
            case 40442:
                return (char) 40557;
            case 40445:
                return (char) 40500;
            case 40455:
                return (char) 40559;
            case 40458:
                return (char) 19737;
            case 40460:
                return (char) 40561;
            case 40469:
                return (char) 40492;
            case 40474:
                return (char) 40550;
            case 40475:
                return (char) 40563;
            case 40477:
                return (char) 40514;
            case 40568:
            case 40572:
                return (char) 30839;
            case 40569:
                return (char) 21688;
            case 40570:
                return (char) 40574;
            case 40573:
                return (char) 30416;
            case 40581:
                return (char) 29389;
            case 40599:
                return (char) 20029;
            case 40613:
                return (char) 40614;
            case 40617:
                return (char) 40632;
            case 40623:
                return (char) 26354;
            case 40629:
                return (char) 38754;
            case 40636:
            case 40637:
                return (char) 20040;
            case 40643:
                return (char) 40644;
            case 40652:
                return (char) 40649;
            case 40655:
                return (char) 31896;
            case 40670:
                return (char) 28857;
            case 40680:
                return (char) 20826;
            case 40690:
                return (char) 40682;
            case 40692:
                return (char) 38665;
            case 40694:
                return (char) 40673;
            case 40695:
                return (char) 40681;
            case 40701:
                return (char) 40702;
            case 40703:
                return (char) 40715;
            case 40713:
                return (char) 40717;
            case 40725:
                return (char) 20908;
            case 40756:
                return (char) 40761;
            case 40775:
                return (char) 40772;
            case 40778:
                return (char) 40784;
            case 40779:
                return (char) 25995;
            case 40783:
                return (char) 40785;
            case 40786:
                return (char) 40831;
            case 40788:
                return (char) 40832;
            case 40793:
                return (char) 40837;
            case 40796:
                return (char) 40839;
            case 40799:
                return (char) 40835;
            case 40800:
                return (char) 40838;
            case 40801:
                return (char) 40836;
            case 40803:
                return (char) 20986;
            case 40806:
                return (char) 40840;
            case 40810:
                return (char) 40842;
            case 40812:
                return (char) 40841;
            case 40818:
                return (char) 40843;
            case 40822:
                return (char) 33133;
            case 40823:
                return (char) 40844;
            case 40845:
                return (char) 40857;
            case 40848:
                return (char) 24222;
            case 40849:
                return (char) 19886;
            case 40852:
                return (char) 40858;
            case 40853:
                return (char) 40859;
            case 40860:
                return (char) 40863;
            default:
                return c;
        }
    }

    public static void toSimp(StringBuilder sb) {
        int length = sb.length();
        for (int i = 0; i < length; i++) {
            sb.setCharAt(i, toSimp(sb.charAt(i)));
        }
    }

    static char toWB(char c) {
        switch (c) {
            case 'a':
                return (char) 24037;
            case 'b':
                return (char) 23376;
            case 'c':
                return (char) 21448;
            case 'd':
                return (char) 22823;
            case 'e':
                return (char) 26376;
            case 'f':
                return (char) 22303;
            case 'g':
                return (char) 29579;
            case 'h':
                return (char) 30446;
            case 'i':
                return (char) 27700;
            case 'j':
                return (char) 26085;
            case 'k':
                return (char) 21475;
            case 'l':
                return (char) 30000;
            case 'm':
                return (char) 23665;
            case 'n':
                return (char) 24050;
            case 'o':
                return (char) 28779;
            case 'p':
                return (char) 20043;
            case 'q':
                return (char) 37329;
            case 'r':
                return (char) 30333;
            case 's':
                return (char) 26408;
            case 't':
                return (char) 31166;
            case 'u':
                return (char) 31435;
            case 'v':
                return (char) 22899;
            case 'w':
                return (char) 20154;
            case 'x':
                return (char) 32415;
            case 'y':
                return (char) 35328;
            default:
                return (char) 0;
        }
    }

    public static boolean viD(char c) {
        char lowerCase = Character.toLowerCase(c);
        return lowerCase == 226 || lowerCase == 234 || lowerCase == 244 || lowerCase == 259 || lowerCase == 417 || lowerCase == 432;
    }

    public static int viFV(CharSequence charSequence, int i) {
        int i2 = i;
        while (i2 >= 0 && !viD(charSequence.charAt(i2))) {
            i2--;
        }
        if (i2 != -1) {
            return i2;
        }
        int i3 = i;
        while (i3 >= 0 && !viV(charSequence.charAt(i3))) {
            i3--;
        }
        if (i3 > 0 && i3 == i) {
            int i4 = i3 - 1;
            char cCharAt = charSequence.charAt(i4);
            if (viV(cCharAt)) {
                if (i3 > 1) {
                    char lowerCase = Character.toLowerCase(charSequence.charAt(i3 - 2));
                    if (lowerCase != 'g') {
                        if (lowerCase == 'q') {
                        }
                    } else if (cCharAt == 'i') {
                        return i3;
                    }
                    if (cCharAt == 'u') {
                        return i3;
                    }
                }
                return i4;
            }
        }
        return i3;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:100:0x0103 A[PHI: r4 r7
      0x0103: PHI (r4v9 ??) = 
      (r4v8 ??)
      (r4v21 ??)
      (r4v22 ??)
      (r4v23 ??)
      (r4v24 ??)
      (r4v25 ??)
      (r4v14 ??)
      (r4v26 ??)
      (r4v27 ??)
      (r4v28 ??)
      (r4v29 ??)
     binds: [B:105:0x010c, B:98:0x0100, B:83:0x00df, B:73:0x00cc, B:66:0x00bd, B:67:0x00bf, B:70:0x00c4, B:63:0x00b6, B:58:0x00aa, B:47:0x008e, B:53:0x009c] A[DONT_GENERATE, DONT_INLINE]
      0x0103: PHI (r7v4 boolean) = 
      (r7v2 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
     binds: [B:105:0x010c, B:98:0x0100, B:83:0x00df, B:73:0x00cc, B:66:0x00bd, B:67:0x00bf, B:70:0x00c4, B:63:0x00b6, B:58:0x00aa, B:47:0x008e, B:53:0x009c] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:101:0x0105  */
    /* JADX WARN: Code duplicated, block: B:102:0x0107 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:106:0x0110  */
    /* JADX WARN: Code duplicated, block: B:107:0x0113  */
    /* JADX WARN: Code duplicated, block: B:108:0x0115 A[DONT_INVERT, PHI: r4 r7 r8
      0x0115: PHI (r4v11 ??) = 
      (r4v7 ??)
      (r4v7 ??)
      (r4v7 ??)
      (r4v7 ??)
      (r4v9 ??)
      (r4v7 ??)
      (r4v7 ??)
      (r4v7 ??)
      (r4v7 ??)
      (r4v7 ??)
      (r4v7 ??)
      (r4v7 ??)
     binds: [B:88:0x00ea, B:107:0x0113, B:106:0x0110, B:93:0x00f6, B:100:0x0103, B:75:0x00cf, B:79:0x00d7, B:65:0x00b9, B:55:0x00a0, B:72:0x00ca, B:73:0x00cc, B:60:0x00ae] A[DONT_GENERATE, DONT_INLINE]
      0x0115: PHI (r7v6 boolean) = 
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v4 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
      (r7v1 boolean)
     binds: [B:88:0x00ea, B:107:0x0113, B:106:0x0110, B:93:0x00f6, B:100:0x0103, B:75:0x00cf, B:79:0x00d7, B:65:0x00b9, B:55:0x00a0, B:72:0x00ca, B:73:0x00cc, B:60:0x00ae] A[DONT_GENERATE, DONT_INLINE]
      0x0115: PHI (r8v4 char) = 
      (r8v0 char)
      (r8v1 char)
      (r8v2 char)
      (r8v0 char)
      (r8v3 char)
      (r8v7 char)
      (r8v7 char)
      (r8v8 char)
      (r8v9 char)
      (r8v7 char)
      (r8v7 char)
      (r8v10 char)
     binds: [B:88:0x00ea, B:107:0x0113, B:106:0x0110, B:93:0x00f6, B:100:0x0103, B:75:0x00cf, B:79:0x00d7, B:65:0x00b9, B:55:0x00a0, B:72:0x00ca, B:73:0x00cc, B:60:0x00ae] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:109:0x0117 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:110:0x0119  */
    /* JADX WARN: Code duplicated, block: B:111:0x0129 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:112:0x012b  */
    /* JADX WARN: Code duplicated, block: B:114:0x0135  */
    /* JADX WARN: Code duplicated, block: B:127:0x016a  */
    /* JADX WARN: Code duplicated, block: B:128:0x016c  */
    /* JADX WARN: Code duplicated, block: B:137:0x0182  */
    /* JADX WARN: Code duplicated, block: B:139:0x0190  */
    /* JADX WARN: Code duplicated, block: B:22:0x0058  */
    /* JADX WARN: Code duplicated, block: B:49:0x0093  */
    /* JADX WARN: Code duplicated, block: B:56:0x00a4  */
    /* JADX WARN: Code duplicated, block: B:67:0x00bf A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:70:0x00c4  */
    /* JADX WARN: Code duplicated, block: B:71:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:75:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:76:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:78:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:79:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:80:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:82:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:85:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:86:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:87:0x00e8  */
    /* JADX WARN: Code duplicated, block: B:89:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:91:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:93:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:94:0x00f8 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:95:0x00fa A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:96:0x00fc A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:97:0x00fe  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v10 */
    /* JADX WARN: Type inference failed for: r4v11 */
    /* JADX WARN: Type inference failed for: r4v12 */
    /* JADX WARN: Type inference failed for: r4v13 */
    /* JADX WARN: Type inference failed for: r4v14 */
    /* JADX WARN: Type inference failed for: r4v15 */
    /* JADX WARN: Type inference failed for: r4v17 */
    /* JADX WARN: Type inference failed for: r4v18 */
    /* JADX WARN: Type inference failed for: r4v19 */
    /* JADX WARN: Type inference failed for: r4v20 */
    /* JADX WARN: Type inference failed for: r4v21 */
    /* JADX WARN: Type inference failed for: r4v22 */
    /* JADX WARN: Type inference failed for: r4v23 */
    /* JADX WARN: Type inference failed for: r4v24 */
    /* JADX WARN: Type inference failed for: r4v25 */
    /* JADX WARN: Type inference failed for: r4v26 */
    /* JADX WARN: Type inference failed for: r4v27 */
    /* JADX WARN: Type inference failed for: r4v28 */
    /* JADX WARN: Type inference failed for: r4v29 */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v7 */
    /* JADX WARN: Type inference failed for: r4v8 */
    /* JADX WARN: Type inference failed for: r4v9 */
    public static CharSequence viIme() {
        int iViFV;
        char cCharAt;
        char lowerCase;
        char cViTone;
        char c;
        char upperCase;
        char[] cArr = M.w.dc;
        int size = M.w.size();
        StringBuilder sbGsb = M.gsb();
        char c2 = cArr[0];
        sbGsb.append(c2);
        if (size == 0) {
            return sbGsb;
        }
        int i = 1;
        boolean z = false;
        ?? ViV = viV(Character.toLowerCase(c2));
        while (i < size) {
            char c3 = cArr[i];
            int length = sbGsb.length();
            char cCharAt2 = length > 0 ? sbGsb.charAt(length - 1) : (char) 0;
            char lowerCase2 = Character.toLowerCase(c3);
            char lowerCase3 = Character.toLowerCase(cCharAt2);
            ?? r4 = ViV;
            r4 = ViV;
            if (viV(lowerCase2) && ViV == 0) {
                r4 = 1;
            }
            V v = M.v;
            if (!V.vni || lowerCase2 > '9') {
                V v2 = M.v;
                if (!V.tlx || lowerCase2 < 'a') {
                    c = 0;
                } else {
                    c = lowerCase2;
                }
            } else {
                c = lowerCase2;
            }
            if (c != '(') {
                upperCase = 226;
                r4 = r4;
                if (c == '^') {
                    if (lowerCase3 != 'a') {
                        if (lowerCase3 == 'e') {
                            if (lowerCase3 == 'o') {
                                if (lowerCase3 == 226) {
                                    if (lowerCase3 != 234) {
                                        r4 = r4;
                                        if (lowerCase3 != 244) {
                                            upperCase = 0;
                                        }
                                    }
                                }
                            }
                            upperCase = 244;
                        }
                        upperCase = 234;
                    }
                    if (upperCase == 0) {
                        sbGsb.append(c3);
                    } else if (upperCase != lowerCase3) {
                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                        sbGsb.append(c3);
                        r4 = 101;
                    } else {
                        if (lowerCase3 != cCharAt2) {
                            upperCase = Character.toUpperCase(upperCase);
                        }
                        sbGsb.setCharAt(length - 1, upperCase);
                    }
                } else if (c == 'a') {
                    if (lowerCase3 != 'a' && lowerCase3 != 226) {
                        upperCase = 0;
                    }
                    if (upperCase == 0) {
                        sbGsb.append(c3);
                    } else if (upperCase != lowerCase3) {
                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                        sbGsb.append(c3);
                        r4 = 101;
                    } else {
                        if (lowerCase3 != cCharAt2) {
                            upperCase = Character.toUpperCase(upperCase);
                        }
                        sbGsb.setCharAt(length - 1, upperCase);
                    }
                } else if (c == 'j') {
                    r4 = r4;
                    r4 = r4;
                    if (r4 != 101 && r4 != 0) {
                        if (r4 == lowerCase2) {
                            r4 = 101;
                        } else {
                            r4 = lowerCase2;
                        }
                    }
                    upperCase = 0;
                    if (upperCase == 0) {
                        sbGsb.append(c3);
                    } else if (upperCase != lowerCase3) {
                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                        sbGsb.append(c3);
                        r4 = 101;
                    } else {
                        if (lowerCase3 != cCharAt2) {
                            upperCase = Character.toUpperCase(upperCase);
                        }
                        sbGsb.setCharAt(length - 1, upperCase);
                    }
                } else {
                    if (c == 'o') {
                        if (lowerCase3 != 'o') {
                            r4 = r4;
                            if (lowerCase3 != 244) {
                            }
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        }
                        upperCase = 244;
                        if (upperCase == 0) {
                            sbGsb.append(c3);
                        } else if (upperCase != lowerCase3) {
                            sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                            sbGsb.append(c3);
                            r4 = 101;
                        } else {
                            if (lowerCase3 != cCharAt2) {
                                upperCase = Character.toUpperCase(upperCase);
                            }
                            sbGsb.setCharAt(length - 1, upperCase);
                        }
                    } else if (c == 'z') {
                        r4 = r4;
                        r4 = r4;
                        if (r4 != 101) {
                            if (r4 == lowerCase2) {
                                r4 = 101;
                            } else {
                                r4 = lowerCase2;
                            }
                        }
                    } else if (c == '*' || c == '+') {
                        upperCase = 259;
                        if (lowerCase3 != 'a') {
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        } else if (lowerCase3 == 'o') {
                            upperCase = 417;
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        } else if (lowerCase3 == 'u') {
                            upperCase = 432;
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        } else if (lowerCase3 != 259) {
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        } else if (lowerCase3 != 417) {
                            upperCase = 417;
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        } else if (lowerCase3 != 432) {
                            upperCase = 432;
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        } else if (!z) {
                            if (z) {
                            }
                            r4 = 101;
                            z = false;
                        } else {
                            r4 = r4;
                            if (r4 != 101) {
                                if (!z || r4 == 0) {
                                    r4 = 101;
                                    z = false;
                                } else {
                                    z = true;
                                }
                            }
                        }
                    } else if (c == 'r' || c == 's') {
                        r4 = r4;
                        r4 = r4;
                        if (r4 != 101) {
                            if (r4 == lowerCase2) {
                                r4 = 101;
                            } else {
                                r4 = lowerCase2;
                            }
                        }
                    } else if (c != 'w') {
                        r4 = r4;
                        if (c != 'x') {
                            switch (c) {
                                case '1':
                                case '2':
                                case '3':
                                case '4':
                                case '5':
                                    r4 = r4;
                                    r4 = r4;
                                    if (r4 != 101) {
                                        if (r4 == lowerCase2) {
                                            r4 = lowerCase2;
                                        } else {
                                            r4 = 101;
                                        }
                                    }
                                    break;
                                case '6':
                                    if (lowerCase3 != 'a') {
                                        if (lowerCase3 == 'e') {
                                            if (lowerCase3 == 'o') {
                                                if (lowerCase3 == 226) {
                                                    if (lowerCase3 != 234) {
                                                        r4 = r4;
                                                        if (lowerCase3 != 244) {
                                                        }
                                                    }
                                                }
                                            }
                                            upperCase = 244;
                                        }
                                        upperCase = 234;
                                    }
                                    if (upperCase == 0) {
                                        sbGsb.append(c3);
                                    } else if (upperCase != lowerCase3) {
                                        if (lowerCase3 != cCharAt2) {
                                            upperCase = Character.toUpperCase(upperCase);
                                        }
                                        sbGsb.setCharAt(length - 1, upperCase);
                                    } else {
                                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                        sbGsb.append(c3);
                                        r4 = 101;
                                    }
                                    break;
                                case '7':
                                case '8':
                                    upperCase = 259;
                                    if (lowerCase3 != 'a') {
                                        if (lowerCase3 == 'o') {
                                            upperCase = 417;
                                            if (upperCase == 0) {
                                                sbGsb.append(c3);
                                            } else if (upperCase != lowerCase3) {
                                                if (lowerCase3 != cCharAt2) {
                                                    upperCase = Character.toUpperCase(upperCase);
                                                }
                                                sbGsb.setCharAt(length - 1, upperCase);
                                            } else {
                                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                                sbGsb.append(c3);
                                                r4 = 101;
                                            }
                                        } else if (lowerCase3 == 'u') {
                                            upperCase = 432;
                                            if (upperCase == 0) {
                                                sbGsb.append(c3);
                                            } else if (upperCase != lowerCase3) {
                                                if (lowerCase3 != cCharAt2) {
                                                    upperCase = Character.toUpperCase(upperCase);
                                                }
                                                sbGsb.setCharAt(length - 1, upperCase);
                                            } else {
                                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                                sbGsb.append(c3);
                                                r4 = 101;
                                            }
                                        } else if (lowerCase3 != 259) {
                                            if (lowerCase3 != 417) {
                                                upperCase = 417;
                                                if (upperCase == 0) {
                                                    sbGsb.append(c3);
                                                } else if (upperCase != lowerCase3) {
                                                    if (lowerCase3 != cCharAt2) {
                                                        upperCase = Character.toUpperCase(upperCase);
                                                    }
                                                    sbGsb.setCharAt(length - 1, upperCase);
                                                } else {
                                                    sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                                    sbGsb.append(c3);
                                                    r4 = 101;
                                                }
                                            } else if (lowerCase3 != 432) {
                                                upperCase = 432;
                                                if (upperCase == 0) {
                                                    sbGsb.append(c3);
                                                } else if (upperCase != lowerCase3) {
                                                    if (lowerCase3 != cCharAt2) {
                                                        upperCase = Character.toUpperCase(upperCase);
                                                    }
                                                    sbGsb.setCharAt(length - 1, upperCase);
                                                } else {
                                                    sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                                    sbGsb.append(c3);
                                                    r4 = 101;
                                                }
                                            } else if (!z) {
                                                if (z) {
                                                }
                                                r4 = 101;
                                                z = false;
                                            } else {
                                                r4 = r4;
                                                if (r4 != 101) {
                                                    if (z) {
                                                    }
                                                    r4 = 101;
                                                    z = false;
                                                }
                                            }
                                        } else if (upperCase == 0) {
                                            sbGsb.append(c3);
                                        } else if (upperCase != lowerCase3) {
                                            if (lowerCase3 != cCharAt2) {
                                                upperCase = Character.toUpperCase(upperCase);
                                            }
                                            sbGsb.setCharAt(length - 1, upperCase);
                                        } else {
                                            sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                            sbGsb.append(c3);
                                            r4 = 101;
                                        }
                                    } else if (upperCase == 0) {
                                        sbGsb.append(c3);
                                    } else if (upperCase != lowerCase3) {
                                        if (lowerCase3 != cCharAt2) {
                                            upperCase = Character.toUpperCase(upperCase);
                                        }
                                        sbGsb.setCharAt(length - 1, upperCase);
                                    } else {
                                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                        sbGsb.append(c3);
                                        r4 = 101;
                                    }
                                    break;
                                case '9':
                                    r4 = r4;
                                    if (lowerCase3 != 'd' || lowerCase3 == 273) {
                                        upperCase = 273;
                                    }
                                    if (upperCase == 0) {
                                        sbGsb.append(c3);
                                    } else if (upperCase != lowerCase3) {
                                        if (lowerCase3 != cCharAt2) {
                                            upperCase = Character.toUpperCase(upperCase);
                                        }
                                        sbGsb.setCharAt(length - 1, upperCase);
                                    } else {
                                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                        sbGsb.append(c3);
                                        r4 = 101;
                                    }
                                    break;
                                default:
                                    switch (c) {
                                        case 'd':
                                            r4 = r4;
                                            if (lowerCase3 != 'd') {
                                            }
                                            upperCase = 273;
                                            if (upperCase == 0) {
                                                sbGsb.append(c3);
                                            } else if (upperCase != lowerCase3) {
                                                if (lowerCase3 != cCharAt2) {
                                                    upperCase = Character.toUpperCase(upperCase);
                                                }
                                                sbGsb.setCharAt(length - 1, upperCase);
                                            } else {
                                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                                sbGsb.append(c3);
                                                r4 = 101;
                                            }
                                            break;
                                        case 'e':
                                            if (lowerCase3 != 'e') {
                                                r4 = r4;
                                                if (lowerCase3 != 234) {
                                                }
                                                if (upperCase == 0) {
                                                    sbGsb.append(c3);
                                                } else if (upperCase != lowerCase3) {
                                                    if (lowerCase3 != cCharAt2) {
                                                        upperCase = Character.toUpperCase(upperCase);
                                                    }
                                                    sbGsb.setCharAt(length - 1, upperCase);
                                                } else {
                                                    sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                                    sbGsb.append(c3);
                                                    r4 = 101;
                                                }
                                            }
                                            upperCase = 234;
                                            if (upperCase == 0) {
                                                sbGsb.append(c3);
                                            } else if (upperCase != lowerCase3) {
                                                if (lowerCase3 != cCharAt2) {
                                                    upperCase = Character.toUpperCase(upperCase);
                                                }
                                                sbGsb.setCharAt(length - 1, upperCase);
                                            } else {
                                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                                sbGsb.append(c3);
                                                r4 = 101;
                                            }
                                            break;
                                        case 'f':
                                            r4 = r4;
                                            r4 = r4;
                                            if (r4 != 101) {
                                                if (r4 == lowerCase2) {
                                                    r4 = lowerCase2;
                                                } else {
                                                    r4 = 101;
                                                }
                                            }
                                            break;
                                    }
                                    break;
                            }
                        } else {
                            r4 = r4;
                            r4 = r4;
                            if (r4 != 101) {
                                if (r4 == lowerCase2) {
                                    r4 = 101;
                                } else {
                                    r4 = lowerCase2;
                                }
                            }
                        }
                    } else {
                        upperCase = 259;
                        if (lowerCase3 != 'a') {
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        } else if (lowerCase3 == 'o') {
                            upperCase = 417;
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        } else if (lowerCase3 == 'u') {
                            upperCase = 432;
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        } else if (lowerCase3 != 259) {
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        } else if (lowerCase3 != 417) {
                            upperCase = 417;
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        } else if (lowerCase3 != 432) {
                            upperCase = 432;
                            if (upperCase == 0) {
                                sbGsb.append(c3);
                            } else if (upperCase != lowerCase3) {
                                sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                                sbGsb.append(c3);
                                r4 = 101;
                            } else {
                                if (lowerCase3 != cCharAt2) {
                                    upperCase = Character.toUpperCase(upperCase);
                                }
                                sbGsb.setCharAt(length - 1, upperCase);
                            }
                        } else if (!z) {
                            r4 = r4;
                            if (r4 != 101) {
                                if (z) {
                                }
                                r4 = 101;
                                z = false;
                            }
                        } else {
                            if (z) {
                            }
                            r4 = 101;
                            z = false;
                        }
                    }
                    upperCase = 0;
                    if (upperCase == 0) {
                        sbGsb.append(c3);
                    } else if (upperCase != lowerCase3) {
                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                        sbGsb.append(c3);
                        r4 = 101;
                    } else {
                        if (lowerCase3 != cCharAt2) {
                            upperCase = Character.toUpperCase(upperCase);
                        }
                        sbGsb.setCharAt(length - 1, upperCase);
                    }
                }
            } else {
                upperCase = 259;
                if (lowerCase3 != 'a') {
                    if (upperCase == 0) {
                        sbGsb.append(c3);
                    } else if (upperCase != lowerCase3) {
                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                        sbGsb.append(c3);
                        r4 = 101;
                    } else {
                        if (lowerCase3 != cCharAt2) {
                            upperCase = Character.toUpperCase(upperCase);
                        }
                        sbGsb.setCharAt(length - 1, upperCase);
                    }
                } else if (lowerCase3 == 'o') {
                    upperCase = 417;
                    if (upperCase == 0) {
                        sbGsb.append(c3);
                    } else if (upperCase != lowerCase3) {
                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                        sbGsb.append(c3);
                        r4 = 101;
                    } else {
                        if (lowerCase3 != cCharAt2) {
                            upperCase = Character.toUpperCase(upperCase);
                        }
                        sbGsb.setCharAt(length - 1, upperCase);
                    }
                } else if (lowerCase3 == 'u') {
                    upperCase = 432;
                    if (upperCase == 0) {
                        sbGsb.append(c3);
                    } else if (upperCase != lowerCase3) {
                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                        sbGsb.append(c3);
                        r4 = 101;
                    } else {
                        if (lowerCase3 != cCharAt2) {
                            upperCase = Character.toUpperCase(upperCase);
                        }
                        sbGsb.setCharAt(length - 1, upperCase);
                    }
                } else if (lowerCase3 != 259) {
                    if (upperCase == 0) {
                        sbGsb.append(c3);
                    } else if (upperCase != lowerCase3) {
                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                        sbGsb.append(c3);
                        r4 = 101;
                    } else {
                        if (lowerCase3 != cCharAt2) {
                            upperCase = Character.toUpperCase(upperCase);
                        }
                        sbGsb.setCharAt(length - 1, upperCase);
                    }
                } else if (lowerCase3 != 417) {
                    upperCase = 417;
                    if (upperCase == 0) {
                        sbGsb.append(c3);
                    } else if (upperCase != lowerCase3) {
                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                        sbGsb.append(c3);
                        r4 = 101;
                    } else {
                        if (lowerCase3 != cCharAt2) {
                            upperCase = Character.toUpperCase(upperCase);
                        }
                        sbGsb.setCharAt(length - 1, upperCase);
                    }
                } else if (lowerCase3 != 432) {
                    upperCase = 432;
                    if (upperCase == 0) {
                        sbGsb.append(c3);
                    } else if (upperCase != lowerCase3) {
                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                        sbGsb.append(c3);
                        r4 = 101;
                    } else {
                        if (lowerCase3 != cCharAt2) {
                            upperCase = Character.toUpperCase(upperCase);
                        }
                        sbGsb.setCharAt(length - 1, upperCase);
                    }
                } else if (!z) {
                    r4 = r4;
                    if (r4 != 101) {
                        if (z) {
                        }
                        r4 = 101;
                        z = false;
                    }
                    upperCase = 0;
                    if (upperCase == 0) {
                        sbGsb.append(c3);
                    } else if (upperCase != lowerCase3) {
                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                        sbGsb.append(c3);
                        r4 = 101;
                    } else {
                        if (lowerCase3 != cCharAt2) {
                            upperCase = Character.toUpperCase(upperCase);
                        }
                        sbGsb.setCharAt(length - 1, upperCase);
                    }
                } else {
                    if (z) {
                    }
                    r4 = 101;
                    z = false;
                    upperCase = 0;
                    if (upperCase == 0) {
                        sbGsb.append(c3);
                    } else if (upperCase != lowerCase3) {
                        sbGsb.setCharAt(length - 1, (char) BinaryDictionary.toAccentLess(cCharAt2));
                        sbGsb.append(c3);
                        r4 = 101;
                    } else {
                        if (lowerCase3 != cCharAt2) {
                            upperCase = Character.toUpperCase(upperCase);
                        }
                        sbGsb.setCharAt(length - 1, upperCase);
                    }
                }
            }
            i++;
            ViV = r4;
        }
        int length2 = sbGsb.length();
        String lowerCase4 = sbGsb.toString().toLowerCase();
        int iIndexOf = lowerCase4.indexOf("ưo");
        if (iIndexOf == -1) {
            iIndexOf = lowerCase4.indexOf("uơ");
        }
        if (z || iIndexOf != -1) {
            viW(sbGsb, length2);
        }
        if (ViV > 101) {
            V v3 = M.v;
            if (V.tlx) {
                iViFV = viFV(sbGsb, length2 - 1);
                if (iViFV != -1) {
                    cCharAt = sbGsb.charAt(iViFV);
                    lowerCase = Character.toLowerCase(cCharAt);
                    cViTone = viTone(ViV == true ? (char) 1 : (char) 0, lowerCase);
                    if (cCharAt != lowerCase) {
                        cViTone = Character.toUpperCase(cViTone);
                    }
                    sbGsb.setCharAt(iViFV, cViTone);
                }
            } else if (ViV <= 53 && ViV >= 49) {
                V v4 = M.v;
                if (V.vni) {
                    iViFV = viFV(sbGsb, length2 - 1);
                    if (iViFV != -1) {
                        cCharAt = sbGsb.charAt(iViFV);
                        lowerCase = Character.toLowerCase(cCharAt);
                        cViTone = viTone(ViV == true ? (char) 1 : (char) 0, lowerCase);
                        if (cCharAt != lowerCase) {
                            cViTone = Character.toUpperCase(cViTone);
                        }
                        sbGsb.setCharAt(iViFV, cViTone);
                    }
                }
            }
        } else if (ViV <= 53) {
            V v5 = M.v;
            if (V.vni) {
                iViFV = viFV(sbGsb, length2 - 1);
                if (iViFV != -1) {
                    cCharAt = sbGsb.charAt(iViFV);
                    lowerCase = Character.toLowerCase(cCharAt);
                    cViTone = viTone(ViV == true ? (char) 1 : (char) 0, lowerCase);
                    if (cCharAt != lowerCase) {
                        cViTone = Character.toUpperCase(cViTone);
                    }
                    sbGsb.setCharAt(iViFV, cViTone);
                }
            }
        }
        return sbGsb;
    }

    private static char viTf(char c) {
        switch (c) {
            case 'a':
                return (char) 224;
            case 'e':
                return (char) 232;
            case 'i':
                return (char) 236;
            case 'o':
                return (char) 242;
            case 'u':
                return (char) 249;
            case 'y':
                return (char) 7923;
            case 226:
                return (char) 7847;
            case 234:
                return (char) 7873;
            case 244:
                return (char) 7891;
            case 252:
                return (char) 476;
            case 259:
                return (char) 7857;
            case 417:
                return (char) 7901;
            case 432:
                return (char) 7915;
            default:
                return (char) 0;
        }
    }

    private static char viTj(char c) {
        switch (c) {
            case 'a':
                return (char) 7841;
            case 'e':
                return (char) 7865;
            case 'i':
                return (char) 7883;
            case 'o':
                return (char) 7885;
            case 'u':
                return (char) 7909;
            case 'y':
                return (char) 7925;
            case 226:
                return (char) 7853;
            case 234:
                return (char) 7879;
            case 244:
                return (char) 7897;
            case 259:
                return (char) 7863;
            case 417:
                return (char) 7907;
            case 432:
                return (char) 7921;
            default:
                return (char) 0;
        }
    }

    static char viTone(char c, char c2) {
        if (c != '\'') {
            if (c != '.') {
                if (c != '?') {
                    if (c != '`' && c != 'f') {
                        if (c != 'j') {
                            if (c != 'x' && c != '~') {
                                if (c != 'r') {
                                    if (c != 's') {
                                        switch (c) {
                                            case '1':
                                                break;
                                            case '2':
                                                break;
                                            case '3':
                                                break;
                                            case '4':
                                                break;
                                            case '5':
                                                break;
                                            default:
                                                return c2;
                                        }
                                    }
                                }
                            }
                            return viTx(c2);
                        }
                    }
                    return viTf(c2);
                }
                return viTr(c2);
            }
            return viTj(c2);
        }
        return viTs(c2);
    }

    private static char viTr(char c) {
        switch (c) {
            case 'a':
                return (char) 7843;
            case 'e':
                return (char) 7867;
            case 'i':
                return (char) 7881;
            case 'o':
                return (char) 7887;
            case 'u':
                return (char) 7911;
            case 'y':
                return (char) 7927;
            case 226:
                return (char) 7849;
            case 234:
                return (char) 7875;
            case 244:
                return (char) 7893;
            case 259:
                return (char) 7859;
            case 417:
                return (char) 7903;
            case 432:
                return (char) 7917;
            default:
                return (char) 0;
        }
    }

    private static char viTs(char c) {
        switch (c) {
            case 'a':
                return (char) 225;
            case 'e':
                return (char) 233;
            case 'i':
                return (char) 237;
            case 'o':
                return (char) 243;
            case 'u':
                return (char) 250;
            case 'y':
                return (char) 253;
            case 226:
                return (char) 7845;
            case 234:
                return (char) 7871;
            case 244:
                return (char) 7889;
            case 252:
                return (char) 472;
            case 259:
                return (char) 7855;
            case 417:
                return (char) 7899;
            case 432:
                return (char) 7913;
            default:
                return (char) 0;
        }
    }

    private static char viTx(char c) {
        switch (c) {
            case 'a':
                return (char) 227;
            case 'e':
                return (char) 7869;
            case 'i':
                return (char) 297;
            case 'o':
                return (char) 245;
            case 'u':
                return (char) 361;
            case 'y':
                return (char) 7929;
            case 226:
                return (char) 7851;
            case 234:
                return (char) 7877;
            case 244:
                return (char) 7895;
            case 259:
                return (char) 7861;
            case 417:
                return (char) 7905;
            case 432:
                return (char) 7919;
            default:
                return (char) 0;
        }
    }

    public static boolean viV(char c) {
        int lowerCase = Character.toLowerCase(BinaryDictionary.toAccentLess(c));
        return lowerCase == 97 || lowerCase == 101 || lowerCase == 105 || lowerCase == 111 || lowerCase == 117 || lowerCase == 121;
    }

    private static char viW(char c) {
        char lowerCase = Character.toLowerCase(c);
        char c2 = 0;
        boolean z = lowerCase != c;
        if (lowerCase == 'o') {
            c2 = 417;
        } else if (lowerCase == 'u') {
            c2 = 432;
        }
        return z ? Character.toUpperCase(c2) : c2;
    }

    public static void viW(StringBuilder sb, int i) {
        for (int i2 = 0; i2 < i; i2++) {
            char cViW = viW(sb.charAt(i2));
            if (cViW != 0) {
                sb.replace(i2, i2 + 1, Character.toString(cViW));
            }
        }
    }
}
