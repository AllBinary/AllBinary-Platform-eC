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
// package org.allbinary.business.user.password
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringValidationUtil"
import "UserData"
import "StringUtil"
import "Random"
import "SuperCrypt"
import "BasicArrayListD"
import "BasicArrayList"
import "StdUtil"
import "HashMap"
import "EntryData"

public class Password : JObject
{
public:
   LogUtil logUtil;
   JString password;

   void jfields_Password()
   {
    this.logUtil = LogUtil_getInstance();
   }
   Password jinit_Password_1(JString password)
   {
      jinit_JObject_0();
      jfields_Password();
      {
        this.password = password;
      }
      return this;
   }
   virtual void set_(JString value)
   {
        this.password = value;
   }
   virtual JString get_()
   {
        return this.password;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp1;
      StringValidationUtil jtemp2;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean valid;
            valid = true;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VALIDATION)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Password: ")), JR_ofString(this.password)), this, commonStrings.IS_VALID);
            }
            jtemp2 = StringValidationUtil_getInstance();
            if (!jtemp2.isValidRequired(this.password, 6, (UserData_jclinit(), UserData_MAXLEN))) {
                jtemp3 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VALIDATION)) {
                    this.logUtil.putF(JR_lit("Password is invalid"), this, commonStrings.IS_VALID);
                }
                valid = false;
            }
            { Boolean jreturnValue = valid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VALIDATIONERROR)) {
                this.logUtil.put(JR_lit("Failed to validate form"), JR_lit("Password"), commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString getValidationInfo()
   {
      StringValidationUtil jtemp5;
        StringUtil stringUtil;
        jtemp5 = StringValidationUtil_getInstance();
        if (!jtemp5.isValidRequired(this.password, 6, (UserData_jclinit(), UserData_MAXLEN))) {
            return JR_lit("Please enter a Password with more than 6 characters.<br />");
        }
        stringUtil = StringUtil_getInstance();
        return stringUtil.EMPTY_STRING;
   }
   virtual BasicArrayList toVector(JString secret)
   {
      StringUtil jtemp6;
      Random jtemp7;
      Integer jtemp8;
      SuperCrypt jtemp9;
        int random;
        BasicArrayList vector;
        jtemp6 = StringUtil_getInstance();
        this.password = jtemp6.getNonNull(this.password);
        jtemp7 = (Random { }).jinit_Random_0();
        random = jtemp7.nextInt_1((SuperCrypt_jclinit(), SuperCrypt_KEYMAX));
        vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp8 = (Integer { }).jinit_Integer_1(random);
        vector.add(jtemp8.toString());
        vector.add(secret);
        jtemp9 = (SuperCrypt { }).jinit_SuperCrypt_1(random);
        vector.add(jtemp9.encrypt(this.password));
        return vector;
   }
   virtual HashMap toHashMap(JString secret)
   {
      StringUtil jtemp10;
      StdUtil jtemp11;
      Random jtemp12;
      EntryData jtemp13;
      Integer jtemp14;
      SuperCrypt jtemp15;
        HashMap values;
        int random;
        jtemp10 = StringUtil_getInstance();
        this.password = jtemp10.getNonNull(this.password);
        jtemp11 = StdUtil_getInstance();
        values = jtemp11.createHashMap();
        jtemp12 = (Random { }).jinit_Random_0();
        random = jtemp12.nextInt_1((SuperCrypt_jclinit(), SuperCrypt_KEYMAX));
        jtemp13 = EntryData_getInstance();
        jtemp14 = (Integer { }).jinit_Integer_1(random);
        values.put(jtemp13.ENCRYPTION, jtemp14.toString());
        values.put((UserData_jclinit(), UserData_SECRET), secret);
        jtemp15 = (SuperCrypt { }).jinit_SuperCrypt_1(random);
        values.put((UserData_jclinit(), UserData_PASSWORD), jtemp15.encrypt(this.password));
        return values;
   }
};


void Password_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


