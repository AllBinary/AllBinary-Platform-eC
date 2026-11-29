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
import "TransactionResultInterface"
import "LogUtil"
import "CommonStrings"
import "HashMap"
import "Tokenizer"
import "CommonSeps"
import "BasicArrayListD"
import "BasicArrayList"
import "ABHashtable"
import "PaymentTransactionKeysFactory"
import "StringUtil"

public class TransactionResult : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   HashMap keyValuePairs;
   JString result;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransactionResultInterface") || JObject::jimplements(jname);
   }

   void jfields_TransactionResult()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   TransactionResult jinit_TransactionResult_1_String(JString result)
   {
      CommonSeps jtemp1;
      CommonSeps jtemp2;
      jinit_JObject_0();
      jfields_TransactionResult();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Tokenizer tokenizer;
            BasicArrayList tokens;
            Tokenizer tokenizer2;
            ABHashtable hashtable;
            this.result = result;
            jtemp1 = CommonSeps_getInstance();
            tokenizer = (Tokenizer { }).jinit_Tokenizer_1(jtemp1.AMPERSAND);
            tokens = tokenizer.getTokensFromString(result, (BasicArrayListD { }).jinit_BasicArrayListD_0());
            jtemp2 = CommonSeps_getInstance();
            tokenizer2 = (Tokenizer { }).jinit_Tokenizer_1(jtemp2.EQUALS);
            hashtable = tokenizer2.getTokens(tokens);
            this.keyValuePairs.putAll(hashtable);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString exceptionMessage;
            exceptionMessage = JR_lit("TransactionResult Constructor Failed");
            this.logUtil.putF(exceptionMessage, this, this.commonStrings.CONSTRUCTOR);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   TransactionResult jinit_TransactionResult_1_HashMap(HashMap keyValuePairs)
   {
      jinit_JObject_0();
      jfields_TransactionResult();
      {
        keyValuePairs = keyValuePairs;
        this.result = JR_lit("Needs to have the hashmap converted to string for other constructor");
      }
      return this;
   }
   virtual JString toString()
   {
        return this.result;
   }
   virtual HashMap toHashMap()
   {
        return this.keyValuePairs;
   }
   BasicArrayList getAllPossibleKeys()
   {
        PaymentTransactionKeysFactory paymentTransactionKeysFactory;
        BasicArrayList verisignResponseKeys;
        paymentTransactionKeysFactory = PaymentTransactionKeysFactory_getInstance();
        verisignResponseKeys = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        verisignResponseKeys.add(paymentTransactionKeysFactory.RESULT.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.PNREF.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.RESPMSG.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.AUTHCODE.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.AVSADDR.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.AVSZIP.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.ORIGRESULT.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.STATUS.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.FRAUDCODE.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.FRAUDMSG.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.ERRCODE.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.SCORE.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.REASON1.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.REASON2.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.REASON3.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION1.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION2.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION3.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION4.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION5.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION6.toString());
        verisignResponseKeys.add(paymentTransactionKeysFactory.EXCEPTION7.toString());
        return verisignResponseKeys;
   }
   virtual BasicArrayList getValues()
   {
        BasicArrayList keyVector;
        BasicArrayList valueVector;
        int size;
        keyVector = this.getAllPossibleKeys();
        valueVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = keyVector.size();
        { int i; for (i = 0; i < size; i++) {
            JString key;
            key = ((JString)(keyVector.get_(i)));
            if (this.keyValuePairs.containsKey(key)) {
                valueVector.add(this.keyValuePairs.get_(key));
            } else {
                StringUtil stringUtil;
                stringUtil = StringUtil_getInstance();
                valueVector.add(stringUtil.EMPTY_STRING);
            }
        } }
        return valueVector;
   }
   virtual JString getPnRef()
   {
      PaymentTransactionKeysFactory jtemp3;
        jtemp3 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp3.PNREF.toString())));
   }
   virtual JString getRespMsg()
   {
      PaymentTransactionKeysFactory jtemp4;
        jtemp4 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp4.RESPMSG.toString())));
   }
   virtual JString getResult()
   {
      PaymentTransactionKeysFactory jtemp5;
        jtemp5 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp5.RESULT.toString())));
   }
   virtual JString getScore()
   {
      PaymentTransactionKeysFactory jtemp6;
        jtemp6 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp6.SCORE.toString())));
   }
   virtual JString getStatus()
   {
      PaymentTransactionKeysFactory jtemp7;
        jtemp7 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp7.STATUS.toString())));
   }
   virtual JString getFraudCode()
   {
      PaymentTransactionKeysFactory jtemp8;
        jtemp8 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp8.FRAUDCODE.toString())));
   }
   virtual JString getFraudMsg()
   {
      PaymentTransactionKeysFactory jtemp9;
        jtemp9 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp9.FRAUDMSG.toString())));
   }
   virtual JString getOrigResult()
   {
      PaymentTransactionKeysFactory jtemp10;
        jtemp10 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp10.ORIGRESULT.toString())));
   }
   virtual JString getAvsAddr()
   {
      PaymentTransactionKeysFactory jtemp11;
        jtemp11 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp11.AVSADDR.toString())));
   }
   virtual JString getAvsZip()
   {
      PaymentTransactionKeysFactory jtemp12;
        jtemp12 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp12.AVSZIP.toString())));
   }
   virtual JString getErrCode()
   {
      PaymentTransactionKeysFactory jtemp13;
        jtemp13 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp13.ERRCODE.toString())));
   }
   virtual JString getException1()
   {
      PaymentTransactionKeysFactory jtemp14;
        jtemp14 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp14.EXCEPTION1.toString())));
   }
   virtual JString getException2()
   {
      PaymentTransactionKeysFactory jtemp15;
        jtemp15 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp15.EXCEPTION2.toString())));
   }
   virtual JString getException3()
   {
      PaymentTransactionKeysFactory jtemp16;
        jtemp16 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp16.EXCEPTION3.toString())));
   }
   virtual JString getException4()
   {
      PaymentTransactionKeysFactory jtemp17;
        jtemp17 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp17.EXCEPTION4.toString())));
   }
   virtual JString getException5()
   {
      PaymentTransactionKeysFactory jtemp18;
        jtemp18 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp18.EXCEPTION5.toString())));
   }
   virtual JString getException6()
   {
      PaymentTransactionKeysFactory jtemp19;
        jtemp19 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp19.EXCEPTION6.toString())));
   }
   virtual JString getException7()
   {
      PaymentTransactionKeysFactory jtemp20;
        jtemp20 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp20.EXCEPTION7.toString())));
   }
   virtual JString getReason1()
   {
      PaymentTransactionKeysFactory jtemp21;
        jtemp21 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp21.REASON1.toString())));
   }
   virtual JString getReason2()
   {
      PaymentTransactionKeysFactory jtemp22;
        jtemp22 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp22.REASON2.toString())));
   }
   virtual JString getReason3()
   {
      PaymentTransactionKeysFactory jtemp23;
        jtemp23 = PaymentTransactionKeysFactory_getInstance();
        return ((JString)(this.keyValuePairs.get_(jtemp23.REASON3.toString())));
   }
};


void TransactionResult_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


