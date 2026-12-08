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
// package org.allbinary.logic.system.security.crypt.jcehelper
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CryptInterface"
import "Cipher"
import "SecretKey"
import "CommonStrings"
import "PreLogUtil"
import "SunJCE"
import "Provider"
import "Security"
import "KeySpecFactory"
import "KeySpec"
import "SecretKeyFactory"

public class AbBasicCrypt : JObject
{
public:
   Cipher cipher;
   SecretKey secretKey;
   JString algorithm;
   char * key;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CryptInterface") || JObject::jimplements(jname);
   }
   AbBasicCrypt jinit_AbBasicCrypt_2(JString algorithm, JString key)
   {
      jinit_JObject_0();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.algorithm = algorithm;
            this.key = key.getBytes();
            this.init();
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_putOE(commonStrings.EXCEPTION, this, JR_lit("AbCrypt(alg,key)"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   void init()
   {
      KeySpecFactory jtemp1;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Provider sunJce;
            KeySpec keySpec;
            SecretKeyFactory keyFactory;
            sunJce = (SunJCE { }).jinit_SunJCE_0();
            Security_addProvider(sunJce);
            jtemp1 = KeySpecFactory_getInstance();
            keySpec = jtemp1.getInstance2(this.algorithm, (void *)(this.key));
            keyFactory = SecretKeyFactory_getInstance1(this.algorithm);
            this.secretKey = keyFactory.generateSecret(keySpec);
            this.cipher = Cipher_getInstance1(this.algorithm);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_putOE(JR_lit("init Failed"), this, commonStrings.INIT, e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual char * encrypt(char * array)
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            char * ivArray;
            char * encrypted;
            char * result;
            this.cipher.init(Cipher_ENCRYPT_MODE, this.secretKey);
            ivArray = this.secretKey.getEncoded();
            encrypted = this.cipher.doFinal((void *)(array));
            result = ((char *) JR_newArray(sizeof(char), JR_len(ivArray) + JR_len(encrypted)));
            PreLogUtil_put(JR_concat(JR_ofString(JR_lit("ivArray Length: ")), JR_ofInt(JR_len(ivArray))), this, JR_lit("encrypt"));
            { int index; for (index = 0; index < JR_len(ivArray); index++) {
                result[index] = ivArray[index];
            } }
            { int index; for (index = 0; index < JR_len(encrypted); index++) {
                result[index + JR_len(ivArray)] = encrypted[index];
            } }
            { char * jreturnValue = result; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            PreLogUtil_putOE(JR_lit("Encrypt Failed"), this, JR_lit("encrypt"), e);
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual char * decrypt(char * array)
   {
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            char * ivArray;
            char * result;
            char * decrypted;
            this.cipher.init(Cipher_DECRYPT_MODE, this.secretKey);
            ivArray = ((char *) JR_newArray(sizeof(char), 8));
            { int index; for (index = 0; index < 8; index++) {
                ivArray[index] = array[index];
            } }
            PreLogUtil_put(JR_concat(JR_ofString(JR_lit("ivArray Length: ")), JR_ofInt(JR_len(ivArray))), this, JR_lit("encrypt"));
            result = ((char *) JR_newArray(sizeof(char), JR_len(array) - JR_len(ivArray)));
            { int index; for (index = JR_len(ivArray); index < JR_len(array); index++) {
                result[index - JR_len(ivArray)] = array[index];
            } }
            decrypted = this.cipher.doFinal((void *)(result));
            { char * jreturnValue = result; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            PreLogUtil_putOE(JR_lit("decrypt Failed"), this, JR_lit("decrypt"), e);
            return null;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
};


void AbBasicCrypt_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


