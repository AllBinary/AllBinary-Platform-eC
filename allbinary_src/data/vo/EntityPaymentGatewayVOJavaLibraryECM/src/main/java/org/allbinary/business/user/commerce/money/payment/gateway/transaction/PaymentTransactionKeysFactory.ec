/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PaymentTransactionKeys"

public class PaymentTransactionKeysFactory : JObject
{
public:
   PaymentTransactionKeys TRXTYPE;
   PaymentTransactionKeys TENDER;
   PaymentTransactionKeys ACCT;
   PaymentTransactionKeys EXPDATE;
   PaymentTransactionKeys AMT;
   PaymentTransactionKeys AUTHCODE;
   PaymentTransactionKeys MICR;
   PaymentTransactionKeys CHECKNUM;
   PaymentTransactionKeys NAME;
   PaymentTransactionKeys STREET;
   PaymentTransactionKeys CITY;
   PaymentTransactionKeys STATE;
   PaymentTransactionKeys ZIP;
   PaymentTransactionKeys DL;
   PaymentTransactionKeys EMAIL;
   PaymentTransactionKeys COMMENT1;
   PaymentTransactionKeys COMMENT2;
   PaymentTransactionKeys ORIGID;
   PaymentTransactionKeys PONUM;
   PaymentTransactionKeys DESC;
   PaymentTransactionKeys DESC1TO4;
   PaymentTransactionKeys INVNUM;
   PaymentTransactionKeys SHIPTOZIP;
   PaymentTransactionKeys SWIPE;
   PaymentTransactionKeys TAXAMT;
   PaymentTransactionKeys COMMCARD;
   PaymentTransactionKeys DUTYAMT;
   PaymentTransactionKeys FRIEGHTAMT;
   PaymentTransactionKeys ORDERDATE;
   PaymentTransactionKeys TAXEXEMPT;
   PaymentTransactionKeys COUNTRYCODE;
   PaymentTransactionKeys CUSTCODE;
   PaymentTransactionKeys CVV2;
   PaymentTransactionKeys ABA;
   PaymentTransactionKeys ACCTTYPE;
   PaymentTransactionKeys DISCOUNT;
   PaymentTransactionKeys FIRSTNAME;
   PaymentTransactionKeys LASTNAME;
   PaymentTransactionKeys SHIPFROMZIP;
   PaymentTransactionKeys PRENOTE;
   PaymentTransactionKeys CHKTYPE;
   PaymentTransactionKeys DOB;
   PaymentTransactionKeys PHONENUM;
   PaymentTransactionKeys SS;
   PaymentTransactionKeys COMPANYNAME;
   PaymentTransactionKeys COUNTRY;
   PaymentTransactionKeys FREIGHTAMT;
   PaymentTransactionKeys SHIPTOCITY;
   PaymentTransactionKeys SHIPTOFIRSTNAME;
   PaymentTransactionKeys SHIPTOLASTNAME;
   PaymentTransactionKeys SHIPTOSTATE;
   PaymentTransactionKeys SHIPTOSTREET;
   PaymentTransactionKeys SPECIAL1;
   PaymentTransactionKeys SPECIAL2;
   PaymentTransactionKeys SPECIAL3;
   PaymentTransactionKeys PARTNER;
   PaymentTransactionKeys VENDOR;
   PaymentTransactionKeys USER;
   PaymentTransactionKeys PWD;
   PaymentTransactionKeys CHKNUM;
   PaymentTransactionKeys AVSADDR;
   PaymentTransactionKeys AVSZIP;
   PaymentTransactionKeys PNREF;
   PaymentTransactionKeys RESPMSG;
   PaymentTransactionKeys RESULT;
   PaymentTransactionKeys ORIGRESULT;
   PaymentTransactionKeys STATUS;
   PaymentTransactionKeys FRAUDCODE;
   PaymentTransactionKeys FRAUDMSG;
   PaymentTransactionKeys ERRCODE;
   PaymentTransactionKeys SCORE;
   PaymentTransactionKeys REASON1;
   PaymentTransactionKeys REASON2;
   PaymentTransactionKeys REASON3;
   PaymentTransactionKeys EXCEPTION1;
   PaymentTransactionKeys EXCEPTION2;
   PaymentTransactionKeys EXCEPTION3;
   PaymentTransactionKeys EXCEPTION4;
   PaymentTransactionKeys EXCEPTION5;
   PaymentTransactionKeys EXCEPTION6;
   PaymentTransactionKeys EXCEPTION7;

   void jfields_PaymentTransactionKeysFactory()
   {
    this.TRXTYPE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("TRXTYPE"));
    this.TENDER = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("TENDER"));
    this.ACCT = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("ACCT"));
    this.EXPDATE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("EXPDATE"));
    this.AMT = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("AMT"));
    this.AUTHCODE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("AUTHCODE"));
    this.MICR = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("MICR"));
    this.CHECKNUM = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("CHECKNUM"));
    this.NAME = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("NAME"));
    this.STREET = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("STREET"));
    this.CITY = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("CITY"));
    this.STATE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("STATE"));
    this.ZIP = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("ZIP"));
    this.DL = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("DL"));
    this.EMAIL = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("EMAIL"));
    this.COMMENT1 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("COMMENT1"));
    this.COMMENT2 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("COMMENT2"));
    this.ORIGID = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("ORIGID"));
    this.PONUM = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("PONUM"));
    this.DESC = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("PaymentTransactionDESC"));
    this.DESC1TO4 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("DESC1TO4"));
    this.INVNUM = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("INVNUM"));
    this.SHIPTOZIP = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SHIPTOZIP"));
    this.SWIPE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SWIPE"));
    this.TAXAMT = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("TAXAMT"));
    this.COMMCARD = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("COMMCARD"));
    this.DUTYAMT = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("DUTYAMT"));
    this.FRIEGHTAMT = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("FRIEGHTAMT"));
    this.ORDERDATE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("ORDERDATE"));
    this.TAXEXEMPT = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("TAXEXEMPT"));
    this.COUNTRYCODE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("COUNTRYCODE"));
    this.CUSTCODE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("CUSTCODE"));
    this.CVV2 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("CVV2"));
    this.ABA = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("ABA"));
    this.ACCTTYPE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("ACCTTYPE"));
    this.DISCOUNT = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("DISCOUNT"));
    this.FIRSTNAME = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("FIRSTNAME"));
    this.LASTNAME = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("LASNAME"));
    this.SHIPFROMZIP = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SHIPFROMZIP"));
    this.PRENOTE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("PRENOTE"));
    this.CHKTYPE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("CHKTYPE"));
    this.DOB = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("DOB"));
    this.PHONENUM = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("PHONENUM"));
    this.SS = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SS"));
    this.COMPANYNAME = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("COMPANYNAME"));
    this.COUNTRY = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("COUNTRY"));
    this.FREIGHTAMT = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("FREIGHTAMT"));
    this.SHIPTOCITY = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SHIPTOCITY"));
    this.SHIPTOFIRSTNAME = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SHIPTOFIRSTNAME"));
    this.SHIPTOLASTNAME = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SHIPTOLASTNAME"));
    this.SHIPTOSTATE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SHIPTOSTATE"));
    this.SHIPTOSTREET = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SHIPTOSTREET"));
    this.SPECIAL1 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SPECIAL1"));
    this.SPECIAL2 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SPECIAL2"));
    this.SPECIAL3 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SPECIAL3"));
    this.PARTNER = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("PARTNER"));
    this.VENDOR = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("VENDOR"));
    this.USER = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("USER"));
    this.PWD = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("PWD"));
    this.CHKNUM = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("CHKNUM"));
    this.AVSADDR = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("AVSADDR"));
    this.AVSZIP = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("AVSZIP"));
    this.PNREF = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("PNREF"));
    this.RESPMSG = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("RESPMSG"));
    this.RESULT = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("RESULT"));
    this.ORIGRESULT = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("ORIGRESULT"));
    this.STATUS = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("STATUS"));
    this.FRAUDCODE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("FRAUDCODE"));
    this.FRAUDMSG = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("FRAUDMSG"));
    this.ERRCODE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("ERRCODE"));
    this.SCORE = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("SCORE"));
    this.REASON1 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("REASON1"));
    this.REASON2 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("REASON2"));
    this.REASON3 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("REASON3"));
    this.EXCEPTION1 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("EXCEPTION1"));
    this.EXCEPTION2 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("EXCEPTION2"));
    this.EXCEPTION3 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("EXCEPTION3"));
    this.EXCEPTION4 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("EXCEPTION4"));
    this.EXCEPTION5 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("EXCEPTION5"));
    this.EXCEPTION6 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("EXCEPTION6"));
    this.EXCEPTION7 = (PaymentTransactionKeys { }).jinit_PaymentTransactionKeys_1(JR_lit("EXCEPTION7"));
   }

   PaymentTransactionKeysFactory jinit_PaymentTransactionKeysFactory_0()
   {
      jinit_JObject_0();
      jfields_PaymentTransactionKeysFactory();
      return this;
   }
};

PaymentTransactionKeysFactory PaymentTransactionKeysFactory_instance;

void PaymentTransactionKeysFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PaymentTransactionKeysFactory_instance = (PaymentTransactionKeysFactory { }).jinit_PaymentTransactionKeysFactory_0();
}

PaymentTransactionKeysFactory PaymentTransactionKeysFactory_getInstance()
{
        return (PaymentTransactionKeysFactory_jclinit(), PaymentTransactionKeysFactory_instance);
}


