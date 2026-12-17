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
import "TsUtil"
import "BaseSecretComposite"
import "CommonStrings"
import "Security"
import "BouncyCastleProvider"
import "PreLogUtil"
import "KeySpecFactory"
import "KeySpec"
import "SecretKeyFactory"
import "SecretKey"
import "Cipher"
import "SecretComposite"
import "NullUtil"

public class AbCrypt : JObject
{
public:
   TsUtil tsUtil;
   BaseSecretComposite secretComposite;
   JString algorithm;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CryptInterface") || JObject::jimplements(jname);
   }

   void jfields_AbCrypt()
   {
    this.tsUtil = TsUtil_getInstance();
    this.secretComposite = (BaseSecretComposite_jclinit(), BaseSecretComposite_NULL_SECRET_COMPOSITE);
   }
   AbCrypt jinit_AbCrypt_1(JString algorithm)
   {
      jinit_JObject_0();
      jfields_AbCrypt();
      {
        this.algorithm = algorithm;
      }
      return this;
   }
   virtual void init(JString keyAsString)
   {
      KeySpecFactory jtemp1;
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            char * key;
            KeySpec keySpec;
            SecretKeyFactory keyFactory;
            SecretKey secretKey;
            Cipher cipher;
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                Security_addProvider((BouncyCastleProvider { }).jinit_BouncyCastleProvider_0());
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e = (Exception)jcaught2;
                PreLogUtil_putOE(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
            key = (void *)(this.tsUtil.getByteArray(keyAsString));
            jtemp1 = KeySpecFactory_getInstance();
            keySpec = jtemp1.getInstance2(this.algorithm, (void *)(key));
            keyFactory = SecretKeyFactory_getInstance1(this.algorithm);
            secretKey = keyFactory.generateSecret(keySpec);
            cipher = Cipher_getInstance1(this.algorithm);
            this.secretComposite = (SecretComposite { }).jinit_SecretComposite_3(secretKey, cipher, (void *)(key));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            PreLogUtil_putOE(JR_lit("init Failed"), this, commonStrings.INIT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual char * encrypt(char * array)
   {
      NullUtil jtemp2;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            { char * jreturnValue = this.secretComposite.encrypt((void *)(array)); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            PreLogUtil_putOE(JR_lit("Encrypt Failed"), this, JR_lit("encrypt"), e);
            jtemp2 = NullUtil_getInstance();
            return jtemp2.NULL_BYTE_ARRAY;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual char * decrypt(char * array)
   {
      NullUtil jtemp3;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            { char * jreturnValue = this.secretComposite.decrypt((void *)(array)); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            PreLogUtil_putOE(JR_lit("decrypt Failed"), this, JR_lit("decrypt"), e);
            jtemp3 = NullUtil_getInstance();
            return jtemp3.NULL_BYTE_ARRAY;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
};


void AbCrypt_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


